const std = @import("std");
const Io = std.Io;
const ffi_headers = @import("src/ffi_headers.zig");
const wayland_pkg = @import("wayland");
const WaylandScanner = wayland_pkg.Scanner;

/// Runs a program at configure time and returns trimmed stdout (null on error).
fn capture(b: *std.Build, argv: []const []const u8) ?[]const u8 {
    switch (b.runFallible(argv, .{ .stderr_behavior = .ignore })) {
        .success => |stdout| return std.mem.trim(u8, stdout, " \n\r\t"),
        else => return null,
    }
}

/// Creates a C-language executable with libc linked.
fn cExe(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    optimize: std.lang.Optimize,
    name: []const u8,
) *std.Build.Step.Compile {
    const mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    return b.addExecutable(.{ .name = name, .root_module = mod });
}

fn dupe(b: *std.Build, s: []const u8) []const u8 {
    return b.allocator.dupe(u8, s) catch @panic("acwm build: out of memory duplicating a configure-time string");
}

/// Attaches a Zig test stub (tests/<name>.zig) to a test artifact.
fn addZigStub(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    optimize: std.lang.Optimize,
    compat_mod: *std.Build.Module,
    ffi_mod: *std.Build.Module,
    unit_tests: *std.Build.Step.Compile,
    name: []const u8,
) void {
    const mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path(b.fmt("tests/{s}.zig", .{name})),
    });
    mod.addImport("cc", compat_mod);
    mod.addImport("ffi", ffi_mod);
    const obj = b.addObject(.{ .name = b.fmt("stub-{s}", .{name}), .root_module = mod });
    unit_tests.root_module.addObject(obj);
    // C-variadic entry points for the tests. The Zig stubs only provide the
    // non-variadic hooks; Zig 0.17.1's self-hosted aarch64 backend cannot be
    // used at all (it inverts conditional branches).
    unit_tests.root_module.addCSourceFile(.{ .file = b.path("tests/support/va_error.c"), .flags = &.{} });
}

/// Applies pkg-config output (cflags + libs) to a C compile step.
fn applyPkgConfig(
    b: *std.Build,
    step: *std.Build.Step.Compile,
    pkgs: []const []const u8,
) void {
    var argv: std.ArrayList([]const u8) = .empty;
    defer argv.deinit(b.allocator);
    argv.append(b.allocator, "pkg-config") catch return;
    argv.appendSlice(b.allocator, &.{ "--cflags", "--libs" }) catch return;
    for (pkgs) |p| argv.append(b.allocator, p) catch return;
    const out = capture(b, argv.items) orelse return;

    var it = std.mem.tokenizeAny(u8, out, " \n\r\t");
    while (it.next()) |tok| {
        if (std.mem.startsWith(u8, tok, "-I")) {
            const path = tok[2..];
            if (path.len > 0)
                step.root_module.addIncludePath(.{ .cwd_relative = dupe(b, path) });
        } else if (std.mem.startsWith(u8, tok, "-L")) {
            const path = tok[2..];
            if (path.len > 0)
                step.root_module.addLibraryPath(.{ .cwd_relative = dupe(b, path) });
        } else if (std.mem.startsWith(u8, tok, "-l")) {
            const lib = tok[2..];
            if (lib.len > 0)
                step.root_module.linkSystemLibrary(dupe(b, lib), .{ .use_pkg_config = .no });
        } else if (tok.len > 1 and tok[0] == '/' and
            (std.mem.endsWith(u8, tok, ".so") or std.mem.endsWith(u8, tok, ".a")))
        {
            // absolute library path (nix style): split into dir + lib name
            const idx = std.mem.findScalarLast(u8, tok, '/') orelse continue;
            const dir = tok[0..idx];
            var name = tok[idx + 1 ..];
            if (std.mem.startsWith(u8, name, "lib"))
                name = name[3..];
            if (std.mem.endsWith(u8, name, ".so"))
                name = name[0 .. name.len - 3];
            if (std.mem.endsWith(u8, name, ".a"))
                name = name[0 .. name.len - 2];
            step.root_module.addLibraryPath(.{ .cwd_relative = dupe(b, dir) });
            step.root_module.linkSystemLibrary(dupe(b, name), .{ .use_pkg_config = .no });
        }
    }
}

/// Runs pkg-config --cflags and returns the -I directories.
fn pkgIncludes(b: *std.Build, pkgs: []const []const u8) [][]const u8 {
    var argv: std.ArrayList([]const u8) = .empty;
    defer argv.deinit(b.allocator);
    argv.append(b.allocator, "pkg-config") catch return &.{};
    argv.appendSlice(b.allocator, &.{"--cflags"}) catch return &.{};
    for (pkgs) |p| argv.append(b.allocator, p) catch return &.{};
    const out = capture(b, argv.items) orelse return &.{};

    var dirs: std.ArrayList([]const u8) = .empty;
    var it = std.mem.tokenizeAny(u8, out, " \n\r\t");
    while (it.next()) |tok| {
        if (std.mem.startsWith(u8, tok, "-I") and tok.len > 2)
            dirs.append(b.allocator, dupe(b, tok[2..])) catch {};
    }
    return dirs.items;
}

fn hasPkg(b: *std.Build, name: []const u8) bool {
    return capture(b, &.{ "pkg-config", "--exists", name }) != null;
}

/// Protocol codegen: wayland-scanner at build step level.
const Protos = struct {
    b: *std.Build,
    gen_server: *std.Build.Step.WriteFile,
    gen_client: *std.Build.Step.WriteFile,
    server_headers: *std.StringHashMap(void),
    client_headers: *std.StringHashMap(void),

    /// Emits private-code .c + headers for one protocol xml.
    /// client_h_name overrides the generated client header file name
    /// (e.g. acwm-launch uses exe-prefixed names). Pass "" for the default.
    /// Returns the .c LazyPath to compile into the executable.
    fn gen(
        self: *const Protos,
        xml: []const u8,
        basename: []const u8,
        need_server: bool,
        need_client: bool,
        client_h_name: []const u8,
    ) std.Build.LazyPath {
        const b = self.b;
        const c_run = b.addSystemCommand(&.{ "wayland-scanner", "private-code" });
        c_run.addFileArg(.{ .cwd_relative = xml });
        const c_file = c_run.addOutputFileArg(b.fmt("{s}-protocol.c", .{basename}));

        if (need_server) {
            const h_run = b.addSystemCommand(&.{ "wayland-scanner", "server-header" });
            h_run.addFileArg(.{ .cwd_relative = xml });
            const h_file = h_run.addOutputFileArg(b.fmt("{s}-protocol.h", .{basename}));
            const dest = b.fmt("{s}-protocol.h", .{basename});
            if (!self.server_headers.contains(dest)) {
                _ = self.gen_server.addCopyFile(h_file, dest);
                self.server_headers.put(dest, {}) catch {};
            }
        }
        if (need_client) {
            const h_name = if (client_h_name.len > 0) client_h_name else b.fmt("{s}-client-protocol.h", .{basename});
            const h_run = b.addSystemCommand(&.{ "wayland-scanner", "client-header" });
            h_run.addFileArg(.{ .cwd_relative = xml });
            const h_file = h_run.addOutputFileArg(h_name);
            if (!self.client_headers.contains(h_name)) {
                _ = self.gen_client.addCopyFile(h_file, h_name);
                self.client_headers.put(h_name, {}) catch {};
            }
        }
        return c_file;
    }
};

/// Resolves the xml path for one compositor protocol by name.
fn serverProtoXml(b: *std.Build, wl_protocol_dir: []const u8, name: []const u8) []const u8 {
    if (std.mem.startsWith(u8, name, "wlr-"))
        return b.fmt("protocols/{s}.xml", .{name});
    if (std.mem.eql(u8, name, "xdg-shell"))
        return b.fmt("{s}/stable/xdg-shell/xdg-shell.xml", .{wl_protocol_dir});
    if (std.mem.eql(u8, name, "cursor-shape-v1"))
        return b.fmt("{s}/staging/cursor-shape/{s}.xml", .{ wl_protocol_dir, name });
    if (std.mem.startsWith(u8, name, "pointer-constraints"))
        return b.fmt("{s}/unstable/pointer-constraints/{s}.xml", .{ wl_protocol_dir, name });
    if (std.mem.startsWith(u8, name, "xdg-output"))
        return b.fmt("{s}/unstable/xdg-output/{s}.xml", .{ wl_protocol_dir, name });
    if (std.mem.eql(u8, name, "tablet-v2"))
        return b.fmt("{s}/stable/tablet/{s}.xml", .{ wl_protocol_dir, name });
    // staging dirs drop the trailing "-v1"; the xml file keeps it
    if (std.mem.endsWith(u8, name, "-v1"))
        return b.fmt("{s}/staging/{s}/{s}.xml", .{ wl_protocol_dir, name[0 .. name.len - 3], name });
    return b.fmt("{s}/staging/{s}/{s}.xml", .{ wl_protocol_dir, name, name });
}

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});
    // Keep in sync with .version in build.zig.zon (the -Dversion default
    // feeds the runtime banner and IPC version string).
    const version = b.option([]const u8, "version", "package version") orelse "0.1.1";
    // System configuration directory: "etc" (prefix-relative) for source
    // builds, "/etc" for distro packages. Consumed by src/config/load.zig
    // through build_options.
    const sysconfdir = b.option([]const u8, "sysconfdir", "System configuration directory (/etc for distro packages)") orelse "etc";
    const sysconfdir_opts = b.addOptions();
    sysconfdir_opts.addOption([]const u8, "sysconfdir", sysconfdir);

    // version string: "0.1.1(<git hash>)" or "0.1.1(release)"
    const commit = capture(b, &.{ "git", "rev-parse", "--short", "HEAD" }) orelse "release";
    const version_define = b.fmt("\"acwm-{s}({s})\"", .{ version, commit });

    // Required at configure time: without it the scanner is handed paths
    // like "/stable/xdg-shell/xdg-shell.xml" and fails deep inside a
    // wayland-scanner run step instead of telling the user what to install.
    const wl_protocol_dir = capture(b, &.{ "pkg-config", "--variable=pkgdatadir", "wayland-protocols" }) orelse
        std.process.fatal("acwm build: pkg-config could not locate wayland-protocols (install wayland-protocols and its .pc file)", .{});

    const io = b.graph.io;
    const root_dir = Io.Dir.cwd().openDir(io, ".", .{}) catch @panic("acwm build: cannot open the project root directory");

    const xwayland = b.option(bool, "xwayland", "Enable Xwayland support (auto)") orelse hasPkg(b, "xcb");
    const tray = b.option(bool, "tray", "Enable the SNI system tray / portal (libsystemd)") orelse hasPkg(b, "libsystemd");
    std.debug.print(
        "acwm configure: version={s} commit={s} xwayland={s} tray={s} sysconfdir={s}\n",
        .{ version, commit, if (xwayland) "on" else "off", if (tray) "on" else "off", sysconfdir },
    );

    // Third-party FFI translation unit. The first-party model is native Zig
    // in src/core; only system/distro headers are translated here.
    const c_header_files = b.addWriteFiles();
    const c_header = c_header_files.add("c_ffi_build.h", b.fmt(
        "{s}{s}#define WLR_USE_UNSTABLE 1\n{s}{s}\n",
        .{
            if (xwayland) "#define XWAYLAND 1\n" else "",
            if (tray) "#define HAVE_TRAY 1\n#include <systemd/sd-bus.h>\n" else "",
            if (xwayland) ffi_headers.xwayland_includes ++ "\n" else "",
            ffi_headers.includes,
        },
    ));
    const c_unit = b.addTranslateC(.{
        .root_source_file = c_header,
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    c_unit.addIncludePath(b.path("."));
    var c_include_pkgs: std.ArrayList([]const u8) = .empty;
    c_include_pkgs.appendSlice(b.allocator, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "libinput", "libcjson", "libdrm" }) catch {};
    if (xwayland)
        c_include_pkgs.appendSlice(b.allocator, &.{ "xcb", "xcb-icccm" }) catch {};
    for (pkgIncludes(b, c_include_pkgs.items)) |dir| {
        c_unit.addIncludePath(.{ .cwd_relative = dir });
    }
    if (tray) {
        c_unit.addCFlags(&.{"-DHAVE_TRAY"});
        for (pkgIncludes(b, &.{"libsystemd"})) |dir| c_unit.addIncludePath(.{ .cwd_relative = dir });
    }
    const c_mod = c_unit.createModule();

    // Legacy facade imported as "cc". It re-exports the native first-party
    // types from src/core (no more C headers for our own model) and the
    // third-party C declarations from the translated "ffi" module. As
    // modules migrate to native imports this facade shrinks.
    const compat_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/compat.zig"),
    });
    compat_mod.addImport("ffi", c_mod);

    // Client-side generated protocol bindings for the translated C client
    // ports (nag/greeter/launch). The Zig-wayland scanner is used by the
    // native clients; these headers/private-code serve the C-API ports.
    var client_protos = Protos{
        .b = b,
        .gen_server = b.addWriteFiles(),
        .gen_client = b.addWriteFiles(),
        .server_headers = blk: {
            const m = b.allocator.create(std.StringHashMap(void)) catch @panic("acwm build: out of memory allocating the protocol header table");
            m.* = std.StringHashMap(void).init(b.allocator);
            break :blk m;
        },
        .client_headers = blk: {
            const m = b.allocator.create(std.StringHashMap(void)) catch @panic("acwm build: out of memory allocating the protocol header table");
            m.* = std.StringHashMap(void).init(b.allocator);
            break :blk m;
        },
    };
    const layer_client_c = client_protos.gen(
        "protocols/wlr-layer-shell-unstable-v1.xml",
        "wlr-layer-shell-unstable-v1",
        false,
        true,
        "wlr-layer-shell-unstable-v1-client-protocol.h",
    );
    const xdg_client_c = client_protos.gen(
        b.fmt("{s}/stable/xdg-shell/xdg-shell.xml", .{wl_protocol_dir}),
        "xdg-shell",
        false,
        true,
        "xdg-shell-client-protocol.h",
    );
    const ftl_client_c = client_protos.gen(
        "protocols/wlr-foreign-toplevel-management-unstable-v1.xml",
        "wlr-foreign-toplevel-management-unstable-v1",
        false,
        true,
        "wlr-foreign-toplevel-management-unstable-v1-client-protocol.h",
    );

    // ------------------------------------------------------------------
    // Zig Wayland client bindings (companion clients)
    // ------------------------------------------------------------------
    const scanner = WaylandScanner.create(b, .{});
    const wayland_client_mod = b.createModule(.{
        .root_source_file = scanner.result,
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    scanner.addSystemProtocol("stable/xdg-shell/xdg-shell.xml");
    scanner.addCustomProtocol(b.path("protocols/wlr-layer-shell-unstable-v1.xml"));
    scanner.addCustomProtocol(b.path("protocols/wlr-foreign-toplevel-management-unstable-v1.xml"));
    scanner.addCustomProtocol(b.path("protocols/wlr-screencopy-unstable-v1.xml"));
    scanner.generate("wl_compositor", 5);
    scanner.generate("wl_shm", 1);
    scanner.generate("wl_seat", 5);
    scanner.generate("wl_output", 4);
    scanner.generate("wl_subcompositor", 1);
    scanner.generate("zwlr_layer_shell_v1", 4);
    scanner.generate("zwlr_foreign_toplevel_manager_v1", 3);
    scanner.generate("zwlr_screencopy_manager_v1", 3);

    // Third-party client libraries (pango/cairo/gdk-pixbuf/sd-bus/xkb).
    const client_ffi_header = b.addWriteFiles().add("client_ffi.h", b.fmt("{s}{s}{s}", .{
        "#define _GNU_SOURCE 1\n",
        if (tray) "#include <systemd/sd-bus.h>\n" else "",
        \\#include <errno.h>
        \\#include <fcntl.h>
        \\#include <poll.h>
        \\#include <stdio.h>
        \\#include <stdlib.h>
        \\#include <string.h>
        \\#include <sys/mman.h>
        \\#include <sys/socket.h>
        \\#include <sys/stat.h>
        \\#include <dirent.h>
        \\#include <math.h>
        \\#include <signal.h>
        \\#include <sys/types.h>
        \\#include <sys/un.h>
        \\#include <sys/wait.h>
        \\#include <time.h>
        \\#include <unistd.h>
        \\#include <wayland-client.h>
        \\#include "wlr-layer-shell-unstable-v1-client-protocol.h"
        \\#include "xdg-shell-client-protocol.h"
        \\#include "wlr-foreign-toplevel-management-unstable-v1-client-protocol.h"
        \\#include <cairo/cairo.h>
        \\#include <pango/pangocairo.h>
        \\#include <gdk-pixbuf/gdk-pixbuf.h>
        \\#include <xkbcommon/xkbcommon.h>
        \\#include <xkbcommon/xkbcommon-names.h>
        \\#include <cjson/cJSON.h>
    }));
    const client_ffi_unit = b.addTranslateC(.{
        .root_source_file = client_ffi_header,
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    for (pkgIncludes(b, &.{ "pangocairo", "cairo", "gdk-pixbuf-2.0", "xkbcommon", "libcjson", "wayland-client" })) |dir| {
        client_ffi_unit.addIncludePath(.{ .cwd_relative = dir });
    }
    if (tray) {
        for (pkgIncludes(b, &.{"libsystemd"})) |dir| client_ffi_unit.addIncludePath(.{ .cwd_relative = dir });
    }
    client_ffi_unit.addIncludePath(client_protos.gen_client.getDirectory());
    const client_ffi_mod = client_ffi_unit.createModule();

    const server_protos = [_][]const u8{
        "xdg-shell",
        "pointer-constraints-unstable-v1",
        "xdg-output-unstable-v1",
        "cursor-shape-v1",
        "tablet-v2",
        "ext-image-copy-capture-v1",
        "ext-image-capture-source-v1",
        "ext-foreign-toplevel-list-v1",
        "ext-workspace-v1",
        "tearing-control-v1",
        "wlr-foreign-toplevel-management-unstable-v1",
        "wlr-layer-shell-unstable-v1",
        "wlr-output-power-management-unstable-v1",
    };

    var protos = Protos{
        .b = b,
        .gen_server = b.addWriteFiles(),
        .gen_client = b.addWriteFiles(),
        .server_headers = blk: {
            const m = b.allocator.create(std.StringHashMap(void)) catch @panic("acwm build: out of memory allocating the protocol header table");
            m.* = std.StringHashMap(void).init(b.allocator);
            break :blk m;
        },
        .client_headers = blk: {
            const m = b.allocator.create(std.StringHashMap(void)) catch @panic("acwm build: out of memory allocating the protocol header table");
            m.* = std.StringHashMap(void).init(b.allocator);
            break :blk m;
        },
    };
    c_unit.addIncludePath(protos.gen_server.getDirectory());

    // ------------------------------------------------------------------
    // acwm (the compositor)
    // ------------------------------------------------------------------
    const compositor = cExe(b, target, optimize, "acwm");
    compositor.root_module.addIncludePath(b.path("."));
    // Dead for the Zig tree: src/config/load.zig reads the sysconfdir
    // from build_options (-Dsysconfdir) instead of a C macro.
    compositor.root_module.addCMacro("VERSION", version_define);
    if (xwayland) compositor.root_module.addCMacro("XWAYLAND", "1");
    if (tray) compositor.root_module.addCMacro("HAVE_TRAY", "1");

    // Native Zig replacements for the last compositor C glue.
    {
        const sig_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/common/sig_ign.zig"),
        });
        const sig_obj = b.addObject(.{ .name = "acwm-sig-ign", .root_module = sig_mod });
        compositor.root_module.addObject(sig_obj);
    }
    if (tray) {
        const tvt_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/bar/tray_vtable.zig"),
        });
        tvt_mod.addImport("cc", compat_mod);
        const tvt_obj = b.addObject(.{ .name = "acwm-tray-vtable", .root_module = tvt_mod });
        compositor.root_module.addObject(tvt_obj);
    }

    // Zig twin of value_parse.c: exports the same C symbols, so the rest of
    // the C tree calls it unchanged.
    const vp_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/value_parse.zig"),
    });
    const vp_obj = b.addObject(.{ .name = "acwm-value-parse", .root_module = vp_mod });
    compositor.root_module.addObject(vp_obj);

    // Native log port (common/log.c is excluded from the C source list).
    const log_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/common/log.zig"),
    });
    log_mod.addImport("cc", compat_mod);
    const log_obj = b.addObject(.{ .name = "acwm-log", .root_module = log_mod });
    compositor.root_module.addObject(log_obj);

    // Zig twin of variable_expand.c: reads/writes the C `config` global via
    // the translated headers ("cc").
    const ve_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/variable_expand.zig"),
    });
    ve_mod.addImport("cc", compat_mod);
    const ve_obj = b.addObject(.{ .name = "acwm-variable-expand", .root_module = ve_mod });
    compositor.root_module.addObject(ve_obj);

    // Zig twin of the bar option group (option_defs.c slice 1): parse_option
    // calls it first under ACWM_ZIG_BAR_OPTION. parse_color/
    // convert_hex_to_rgba stay extern — they resolve to the value-parse
    // object in this link (importing that module here would duplicate its
    // exported symbols across objects).
    const ob_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/option_bar.zig"),
    });
    ob_mod.addImport("cc", compat_mod);
    const ob_obj = b.addObject(.{ .name = "acwm-option-bar", .root_module = ob_mod });
    compositor.root_module.addObject(ob_obj);

    // Zig twin of error_store.c: the config-error log mirror (XDG runtime
    // dir, O_NOFOLLOW, 0600/0700 hardening). Pure libc + cc types.
    const es_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/error_store.zig"),
    });
    es_mod.addImport("cc", compat_mod);
    const es_obj = b.addObject(.{ .name = "acwm-error-store", .root_module = es_mod });
    compositor.root_module.addObject(es_obj);

    // Zig twin of conflict_check.c: keybind/mousebind/axisbind/switchbind/
    // gesturebind conflict detection (pure logic; callbacks stay C ABI for
    // qsort and the generic checker).
    const cc_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/conflict_check.zig"),
    });
    cc_mod.addImport("cc", compat_mod);
    const cc_obj = b.addObject(.{ .name = "acwm-conflict-check", .root_module = cc_mod });
    compositor.root_module.addObject(cc_obj);

    // Zig twin of the idle + session/general option group (option_defs.c
    // slice 2): parse_option calls it after the bar applier.
    const os_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/option_session.zig"),
    });
    os_mod.addImport("cc", compat_mod);
    const os_obj = b.addObject(.{ .name = "acwm-option-session", .root_module = os_mod });
    compositor.root_module.addObject(os_obj);

    // Zig twin of the layout option group (option_defs.c slice 3).
    const ol_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/option_layout.zig"),
    });
    ol_mod.addImport("cc", compat_mod);
    const ol_obj = b.addObject(.{ .name = "acwm-option-layout", .root_module = ol_mod });
    compositor.root_module.addObject(ol_obj);

    // Zig twin of the input/cursor/drag option group (option_defs.c slice 4).
    const oi_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/option_input.zig"),
    });
    oi_mod.addImport("cc", compat_mod);
    const oi_obj = b.addObject(.{ .name = "acwm-option-input", .root_module = oi_mod });
    compositor.root_module.addObject(oi_obj);

    // Zig twin of the visuals option group (option_defs.c slice 5).
    const ovr_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/option_visuals.zig"),
    });
    ovr_mod.addImport("cc", compat_mod);
    const ov_obj = b.addObject(.{ .name = "acwm-option-visuals", .root_module = ovr_mod });
    compositor.root_module.addObject(ov_obj);

    // Zig twin of the device option group (option_defs.c slice 6).
    const od_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/option_device.zig"),
    });
    od_mod.addImport("cc", compat_mod);
    const od_obj = b.addObject(.{ .name = "acwm-option-device", .root_module = od_mod });
    compositor.root_module.addObject(od_obj);

    // Zig twin of the animation option group (option_defs.c slice 7).
    const oa_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/option_animation.zig"),
    });
    oa_mod.addImport("cc", compat_mod);
    const oa_obj = b.addObject(.{ .name = "acwm-option-animation", .root_module = oa_mod });
    compositor.root_module.addObject(oa_obj);

    // Zig twin of the scroller/focus option group (option_defs.c slice 8).
    const osc_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/option_scroller.zig"),
    });
    osc_mod.addImport("cc", compat_mod);
    const osc_obj = b.addObject(.{ .name = "acwm-option-scroller", .root_module = osc_mod });
    compositor.root_module.addObject(osc_obj);

    // Zig twin of the early misc option group (option_defs.c slice 9).
    const om_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/option_misc.zig"),
    });
    om_mod.addImport("cc", compat_mod);
    const om_obj = b.addObject(.{ .name = "acwm-option-misc", .root_module = om_mod });
    compositor.root_module.addObject(om_obj);

    // Zig twin of the jump-label decoration group (option_defs.c slice 10).
    const oj_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/option_jumplabel.zig"),
    });
    oj_mod.addImport("cc", compat_mod);
    const oj_obj = b.addObject(.{ .name = "acwm-option-jumplabel", .root_module = oj_mod });
    compositor.root_module.addObject(oj_obj);

    // Zig twin of the gaps/scratchpad group (option_defs.c slice 11).
    const og_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/option_gaps.zig"),
    });
    og_mod.addImport("cc", compat_mod);
    const og_obj = b.addObject(.{ .name = "acwm-option-gaps", .root_module = og_mod });
    compositor.root_module.addObject(og_obj);

    // Zig twin of the comma-list option parsers (option_defs.c slice 12):
    // scroller_proportion_preset + circle_layout, with the C memory
    // management and strtok/sscanf semantics preserved.
    const oarr_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/option_array.zig"),
    });
    oarr_mod.addImport("cc", compat_mod);
    const oarr_obj = b.addObject(.{ .name = "acwm-option-array", .root_module = oarr_mod });
    compositor.root_module.addObject(oarr_obj);

    // Zig twin of the monitor_rule branch (option_defs.c slice 13).
    const omr_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/option_monitor_rule.zig"),
    });
    omr_mod.addImport("cc", compat_mod);
    const omr_obj = b.addObject(.{ .name = "acwm-monitor-rule", .root_module = omr_mod });
    compositor.root_module.addObject(omr_obj);

    // Zig twin of the tag_rule/layer_rule branches (option_defs.c slice 14).
    const oru_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/option_rules.zig"),
    });
    oru_mod.addImport("cc", compat_mod);
    const oru_obj = b.addObject(.{ .name = "acwm-rules", .root_module = oru_mod });
    compositor.root_module.addObject(oru_obj);

    // Zig twin of the window_rule/window_rule_once branch (slice 15).
    const owr_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/option_window_rule.zig"),
    });
    owr_mod.addImport("cc", compat_mod);
    const owr_obj = b.addObject(.{ .name = "acwm-window-rule", .root_module = owr_mod });
    compositor.root_module.addObject(owr_obj);

    // Zig twin of the device_rule branch (option_defs.c slice 16).
    const odr_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/option_device_rule.zig"),
    });
    odr_mod.addImport("cc", compat_mod);
    const odr_obj = b.addObject(.{ .name = "acwm-device-rule", .root_module = odr_mod });
    compositor.root_module.addObject(odr_obj);

    // Zig twin of the option_defs.c defaults/clamps tail (slice 19):
    // set_value_default/override_config/update_global_var/
    // apply_option_expanded. The C twins are #ifndef-guarded, so the meson
    // build keeps them and this build uses the Zig versions.
    const odf_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/option_defaults.zig"),
    });
    odf_mod.addImport("cc", compat_mod);
    const odf_obj = b.addObject(.{ .name = "acwm-option-defaults", .root_module = odf_mod });
    compositor.root_module.addObject(odf_obj);

    // Zig twin of error_nag.c (slice 20): the config-error nag launcher
    // (wl_client + acwm-nag spawn with edit command).
    const en_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/error_nag.zig"),
    });
    en_mod.addImport("cc", compat_mod);
    const en_obj = b.addObject(.{ .name = "acwm-error-nag", .root_module = en_mod });
    compositor.root_module.addObject(en_obj);

    // Zig twin of binding_parse.c (slice 21): keymap lifecycle, modifier/key/
    // button parsing and the 93-entry parse_func_name dispatch table.
    const bp_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/binding_parse.zig"),
    });
    bp_mod.addImport("cc", compat_mod);
    const bp_obj = b.addObject(.{ .name = "acwm-binding-parse", .root_module = bp_mod });
    compositor.root_module.addObject(bp_obj);

    // Zig twin of load.c (slice 22): config file loading pipeline, path
    // resolution, keymap resolution and the CHVT default bindings.
    const ld_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/load.zig"),
    });
    ld_mod.addImport("cc", compat_mod);
    ld_mod.addImport("build_options", sysconfdir_opts.createModule());
    const ld_obj = b.addObject(.{ .name = "acwm-load", .root_module = ld_mod });
    compositor.root_module.addObject(ld_obj);

    // Zig twin of cleanup.c (slice 23): config teardown.
    const cl_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/cleanup.zig"),
    });
    cl_mod.addImport("cc", compat_mod);
    const cl_obj = b.addObject(.{ .name = "acwm-cleanup", .root_module = cl_mod });
    compositor.root_module.addObject(cl_obj);

    // Zig twin of reapply.c (slice 24): hot-reload reapply layer.
    const ra_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/reapply.zig"),
    });
    ra_mod.addImport("cc", compat_mod);
    const ra_obj = b.addObject(.{ .name = "acwm-reapply", .root_module = ra_mod });
    compositor.root_module.addObject(ra_obj);

    // Zig twin of watcher.c (slice 25): inotify config auto-reload.
    const wt_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/watcher.zig"),
    });
    wt_mod.addImport("cc", compat_mod);
    const wt_obj = b.addObject(.{ .name = "acwm-watcher", .root_module = wt_mod });
    compositor.root_module.addObject(wt_obj);

    // Zig twin of the IPC JSON builders (slice 26). ipc.c keeps everything
    // else; its builder twins are #ifndef ACWM_ZIG_IPC_BUILDERS guarded.
    const ib_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/ipc/ipc_builders.zig"),
    });
    ib_mod.addImport("cc", compat_mod);
    const ib_obj = b.addObject(.{ .name = "acwm-ipc-builders", .root_module = ib_mod });
    compositor.root_module.addObject(ib_obj);

    // Zig twin of the IPC watch/notification layer (slice 27).
    const iw_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/ipc/ipc_watch.zig"),
    });
    iw_mod.addImport("cc", compat_mod);
    const iw_obj = b.addObject(.{ .name = "acwm-ipc-watch", .root_module = iw_mod });
    compositor.root_module.addObject(iw_obj);

    // Zig twin of the IPC server side (slice 28): command dispatcher,
    // watch registration, connection handling, socket init/cleanup.
    const ipc_ver = b.addOptions();
    ipc_ver.addOption([]const u8, "version", b.fmt("acwm-{s}({s})", .{ version, commit }));
    const is_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/ipc/ipc_server.zig"),
    });
    is_mod.addImport("cc", compat_mod);
    is_mod.addImport("build_options", ipc_ver.createModule());
    const is_obj = b.addObject(.{ .name = "acwm-ipc-server", .root_module = is_mod });
    compositor.root_module.addObject(is_obj);

    // Zig twin of the vertical layout family (slice 29).
    const lv_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/layout/vertical.zig"),
    });
    lv_mod.addImport("cc", compat_mod);
    const lv_obj = b.addObject(.{ .name = "acwm-layout-vertical", .root_module = lv_mod });
    compositor.root_module.addObject(lv_obj);

    // Zig twin of the dwindle layout tree (slice 30).
    const dw_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/layout/dwindle.zig"),
    });
    dw_mod.addImport("cc", compat_mod);
    const dw_obj = b.addObject(.{ .name = "acwm-layout-dwindle", .root_module = dw_mod });
    compositor.root_module.addObject(dw_obj);

    // Zig twin of the horizontal layout family (slice 31).
    const lh_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/layout/horizontal.zig"),
    });
    lh_mod.addImport("cc", compat_mod);
    const lh_obj = b.addObject(.{ .name = "acwm-layout-horizontal", .root_module = lh_mod });
    compositor.root_module.addObject(lh_obj);

    // Zig twin of the scroller layout family (slice 32).
    const ls_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/layout/scroll.zig"),
    });
    ls_mod.addImport("cc", compat_mod);
    const ls_obj = b.addObject(.{ .name = "acwm-layout-scroll", .root_module = ls_mod });
    compositor.root_module.addObject(ls_obj);

    // Zig twin of the arrange hub: layouts table, pre-arrange pass, tag
    // gathering and arrange() itself (slice 33).
    const ah_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/layout/arrange.zig"),
    });
    ah_mod.addImport("cc", compat_mod);
    const ah_obj = b.addObject(.{ .name = "acwm-arrange-hub", .root_module = ah_mod });
    compositor.root_module.addObject(ah_obj);

    // Zig twin of the arrange resize/drag family (slice 34).
    const ar_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/layout/arrange_resize.zig"),
    });
    ar_mod.addImport("cc", compat_mod);
    const ar_obj = b.addObject(.{ .name = "acwm-arrange-resize", .root_module = ar_mod });
    compositor.root_module.addObject(ar_obj);

    // Zig twin of the TOML subset parser (slice 35). Decision: hand-port,
    // no external TOML dependency.
    const tp_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/toml_parse.zig"),
    });
    tp_mod.addImport("cc", compat_mod);
    const tp_obj = b.addObject(.{ .name = "acwm-toml-parse", .root_module = tp_mod });
    compositor.root_module.addObject(tp_obj);

    // Zig twin of the cairo/pango text nodes (slice 36).
    const tn_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/draw/text-node.zig"),
    });
    tn_mod.addImport("cc", compat_mod);
    const tn_obj = b.addObject(.{ .name = "acwm-text-node", .root_module = tn_mod });
    compositor.root_module.addObject(tn_obj);

    // Zig twin of the bind tag/view/action cluster (slice 37).
    const bt_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/dispatch/bind_tagview.zig"),
    });
    bt_mod.addImport("cc", compat_mod);
    const bt_obj = b.addObject(.{ .name = "acwm-bind-tagview", .root_module = bt_mod });
    compositor.root_module.addObject(bt_obj);

    // Zig twin of the bind focus/group cluster (slice 38).
    const bf_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/dispatch/bind_focus.zig"),
    });
    bf_mod.addImport("cc", compat_mod);
    const bf_obj = b.addObject(.{ .name = "acwm-bind-focus", .root_module = bf_mod });
    compositor.root_module.addObject(bf_obj);

    // Zig twin of the bind layout/gap/proportion cluster (slice 39).
    const bl_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/dispatch/bind_layout.zig"),
    });
    bl_mod.addImport("cc", compat_mod);
    const bl_obj = b.addObject(.{ .name = "acwm-bind-layout", .root_module = bl_mod });
    compositor.root_module.addObject(bl_obj);

    // Zig twin of the bind smart-move/spawn/layout-cycle cluster (slice 40).
    const bm_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/dispatch/bind_move.zig"),
    });
    bm_mod.addImport("cc", compat_mod);
    const bm_obj = b.addObject(.{ .name = "acwm-bind-move", .root_module = bm_mod });
    compositor.root_module.addObject(bm_obj);

    // Zig twin of the bind view-shift/zoom/option cluster (slice 41).
    const bv_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/dispatch/bind_view.zig"),
    });
    bv_mod.addImport("cc", compat_mod);
    const bv_obj = b.addObject(.{ .name = "acwm-bind-view", .root_module = bv_mod });
    compositor.root_module.addObject(bv_obj);

    // Zig twin of the bind tail cluster: monitors/scroller/dwindle/reload
    // (slice 42).
    const bt2_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/dispatch/bind_tail.zig"),
    });
    bt2_mod.addImport("cc", compat_mod);
    const bt2_obj = b.addObject(.{ .name = "acwm-bind-tail", .root_module = bt2_mod });
    compositor.root_module.addObject(bt2_obj);

    // Zig twin of the bind overview/keyboard-layout cluster (slice 43,
    // completes bind.c).
    const bo_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/dispatch/bind_overview.zig"),
    });
    bo_mod.addImport("cc", compat_mod);
    const bo_obj = b.addObject(.{ .name = "acwm-bind-overview", .root_module = bo_mod });
    compositor.root_module.addObject(bo_obj);

    // Zig twin of the common utility helpers (Phase 5, slice 44).
    const cu_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/common/util.zig"),
    });
    cu_mod.addImport("cc", compat_mod);
    const cu_obj = b.addObject(.{ .name = "acwm-common-util", .root_module = cu_mod });
    compositor.root_module.addObject(cu_obj);

    // Zig twin of the scene-node payload/hit-test helpers (slice 45).
    const cs_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/common/scene_node.zig"),
    });
    cs_mod.addImport("cc", compat_mod);
    const cs_obj = b.addObject(.{ .name = "acwm-scene-node", .root_module = cs_mod });
    compositor.root_module.addObject(cs_obj);

    // Zig twin of the dim node (slice 46).
    const dn_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/draw/dim-node.zig"),
    });
    dn_mod.addImport("cc", compat_mod);
    const dn_obj = b.addObject(.{ .name = "acwm-dim-node", .root_module = dn_mod });
    compositor.root_module.addObject(dn_obj);

    // Zig twin of the animation curves (slice 47).
    const ac_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/animation/common.zig"),
    });
    ac_mod.addImport("cc", compat_mod);
    const ac_obj = b.addObject(.{ .name = "acwm-animation-common", .root_module = ac_mod });
    compositor.root_module.addObject(ac_obj);

    // Zig twin of the tag animation state (slice 47).
    const at_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/animation/tag.zig"),
    });
    at_mod.addImport("cc", compat_mod);
    const at_obj = b.addObject(.{ .name = "acwm-animation-tag", .root_module = at_mod });
    compositor.root_module.addObject(at_obj);

    // Zig twin of the tab chain/strip manager (slice 48).
    const tb_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/manage/tab.zig"),
    });
    tb_mod.addImport("cc", compat_mod);
    const tb_obj = b.addObject(.{ .name = "acwm-manage-tab", .root_module = tb_mod });
    compositor.root_module.addObject(tb_obj);

    // Zig twin of the built-in idle handling (slice 49).
    const id_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/manage/idle.zig"),
    });
    id_mod.addImport("cc", compat_mod);
    const id_obj = b.addObject(.{ .name = "acwm-manage-idle", .root_module = id_mod });
    compositor.root_module.addObject(id_obj);

    // Zig twin of the misc protocol/utility handlers (slice 50).
    const mi_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/manage/misc.zig"),
    });
    mi_mod.addImport("cc", compat_mod);
    const mi_obj = b.addObject(.{ .name = "acwm-manage-misc", .root_module = mi_mod });
    compositor.root_module.addObject(mi_obj);

    // Built-in clipboard/primary-selection persistence.
    const clip_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/manage/clipboard.zig"),
    });
    clip_mod.addImport("cc", compat_mod);
    const clip_obj = b.addObject(.{ .name = "acwm-manage-clipboard", .root_module = clip_mod });
    compositor.root_module.addObject(clip_obj);

    // Zig twin of the layer animations (slice 51).
    const al_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/animation/layer.zig"),
    });
    al_mod.addImport("cc", compat_mod);
    const al_obj = b.addObject(.{ .name = "acwm-animation-layer", .root_module = al_mod });
    compositor.root_module.addObject(al_obj);

    // Zig twin of layer-shell management (slice 52).
    const ly_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/manage/layer.zig"),
    });
    ly_mod.addImport("cc", compat_mod);
    const ly_obj = b.addObject(.{ .name = "acwm-manage-layer", .root_module = ly_mod });
    compositor.root_module.addObject(ly_obj);

    // Zig twin of the monitor query/tag helpers (slice 53).
    const mq_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/manage/monitor_query.zig"),
    });
    mq_mod.addImport("cc", compat_mod);
    const mq_obj = b.addObject(.{ .name = "acwm-monitor-query", .root_module = mq_mod });
    compositor.root_module.addObject(mq_obj);

    // Zig twin of output commit/ICC/rules (slice 54).
    const mo_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/manage/monitor_output.zig"),
    });
    mo_mod.addImport("cc", compat_mod);
    const mo_obj = b.addObject(.{ .name = "acwm-monitor-output", .root_module = mo_mod });
    compositor.root_module.addObject(mo_obj);

    // Zig twin of the output lifecycle and renderer-loss handling (slice 55).
    const ml_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/manage/monitor_lifecycle.zig"),
    });
    ml_mod.addImport("cc", compat_mod);
    const ml_obj = b.addObject(.{ .name = "acwm-monitor-lifecycle", .root_module = ml_mod });
    compositor.root_module.addObject(ml_obj);

    // Zig twin of the output layout/manager/frame handling (slice 56).
    const xw_opts = b.addOptions();
    xw_opts.addOption(bool, "xwayland", xwayland);
    const mops_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/manage/monitor_ops.zig"),
    });
    mops_mod.addImport("cc", compat_mod);
    mops_mod.addImport("build_options", xw_opts.createModule());
    const mops_obj = b.addObject(.{ .name = "acwm-monitor-ops", .root_module = mops_mod });
    compositor.root_module.addObject(mops_obj);

    // Zig twin of output creation (slice 57).
    const mn_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/manage/monitor_new.zig"),
    });
    mn_mod.addImport("cc", compat_mod);
    const mn_obj = b.addObject(.{ .name = "acwm-monitor-new", .root_module = mn_mod });
    compositor.root_module.addObject(mn_obj);

    // Zig twin of the basic client helpers (slice 58).
    const cb_opts = b.addOptions();
    cb_opts.addOption(bool, "xwayland", xwayland);
    const cb_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/manage/client_basic.zig"),
    });
    cb_mod.addImport("cc", compat_mod);
    cb_mod.addImport("build_options", cb_opts.createModule());
    const cb_obj = b.addObject(.{ .name = "acwm-client-basic", .root_module = cb_mod });
    compositor.root_module.addObject(cb_obj);

    // Zig twin of client size/state and XWayland clipping (slice 59).
    const cst_opts = b.addOptions();
    cst_opts.addOption(bool, "xwayland", xwayland);
    const cst_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/manage/client_state.zig"),
    });
    cst_mod.addImport("cc", compat_mod);
    cst_mod.addImport("build_options", cst_opts.createModule());
    const cst_obj = b.addObject(.{ .name = "acwm-client-state", .root_module = cst_mod });
    compositor.root_module.addObject(cst_obj);

    // Zig twin of client lookup/direction/stack helpers (slice 60).
    const clk_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/manage/client_lookup.zig"),
    });
    clk_mod.addImport("cc", compat_mod);
    const clk_obj = b.addObject(.{ .name = "acwm-client-lookup", .root_module = clk_mod });
    compositor.root_module.addObject(clk_obj);

    // Zig twin of client rules and snapping (slice 61).
    const cru_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/manage/client_rules.zig"),
    });
    cru_mod.addImport("cc", compat_mod);
    const cru_obj = b.addObject(.{ .name = "acwm-client-rules", .root_module = cru_mod });
    compositor.root_module.addObject(cru_obj);

    // Zig twin of client geometry/init (slice 62).
    const cin_opts = b.addOptions();
    cin_opts.addOption(bool, "xwayland", xwayland);
    const cin_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/manage/client_init.zig"),
    });
    cin_mod.addImport("cc", compat_mod);
    cin_mod.addImport("build_options", cin_opts.createModule());
    const cin_obj = b.addObject(.{ .name = "acwm-client-init", .root_module = cin_mod });
    compositor.root_module.addObject(cin_obj);

    // Zig twin of client lifecycle/request handlers (slice 63).
    const cli_opts = b.addOptions();
    cli_opts.addOption(bool, "xwayland", xwayland);
    const cli_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/manage/client_lifecycle.zig"),
    });
    cli_mod.addImport("cc", compat_mod);
    cli_mod.addImport("build_options", cli_opts.createModule());
    const cli_obj = b.addObject(.{ .name = "acwm-client-lifecycle", .root_module = cli_mod });
    compositor.root_module.addObject(cli_obj);

    // Zig twin of client focus/view/tag transitions (slice 64).
    const cvw_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/manage/client_view.zig"),
    });
    cvw_mod.addImport("cc", compat_mod);
    const cvw_obj = b.addObject(.{ .name = "acwm-client-view", .root_module = cvw_mod });
    compositor.root_module.addObject(cvw_obj);

    // Zig twin of floating/fullscreen/scratchpad transitions (slice 65).
    const ctr_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/manage/client_transition.zig"),
    });
    ctr_mod.addImport("cc", compat_mod);
    const ctr_obj = b.addObject(.{ .name = "acwm-client-transition", .root_module = ctr_mod });
    compositor.root_module.addObject(ctr_obj);

    // Zig twin of monitor/group/decoration helpers (slice 66).
    const cgr_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/manage/client_group.zig"),
    });
    cgr_mod.addImport("cc", compat_mod);
    const cgr_obj = b.addObject(.{ .name = "acwm-client-group", .root_module = cgr_mod });
    compositor.root_module.addObject(cgr_obj);

    // Zig twin of the XWayland integration (slice 67). Only built when
    // XWayland support is enabled, since Client's X11 fields are conditional.
    if (xwayland) {
        const cxw_opts = b.addOptions();
        cxw_opts.addOption(bool, "xwayland", xwayland);
        const cxw_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/manage/client_xwayland.zig"),
        });
        cxw_mod.addImport("cc", compat_mod);
        cxw_mod.addImport("build_options", cxw_opts.createModule());
        const cxw_obj = b.addObject(.{ .name = "acwm-client-xwayland", .root_module = cxw_mod });
        compositor.root_module.addObject(cxw_obj);
    }

    // Native entry point (replaces main.c's wrapper).
    {
        const entry_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/main_entry.zig"),
        });
        entry_mod.addImport("cc", compat_mod);
        const entry_obj = b.addObject(.{ .name = "acwm-main-entry", .root_module = entry_mod });
        compositor.root_module.addObject(entry_obj);
    }

    // Zig twin of the option dispatcher (slice 98).
    {
        const popt_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/parse_option.zig"),
        });
        popt_mod.addImport("cc", compat_mod);
        const popt_obj = b.addObject(.{ .name = "acwm-parse-option", .root_module = popt_mod });
        compositor.root_module.addObject(popt_obj);
    }

    // Zig twin of the remaining bind action callbacks (slice 97).
    {
        const bca_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/dispatch/bind_actions.zig"),
        });
        bca_mod.addImport("cc", compat_mod);
        const bca_obj = b.addObject(.{ .name = "acwm-bind-actions", .root_module = bca_mod });
        compositor.root_module.addObject(bca_obj);
    }

    // Zig twin of the remaining IPC helpers (slice 96).
    {
        const ipch_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/ipc/ipc_helpers.zig"),
        });
        ipch_mod.addImport("cc", compat_mod);
        const ipch_obj = b.addObject(.{ .name = "acwm-ipc-helpers", .root_module = ipch_mod });
        compositor.root_module.addObject(ipch_obj);
    }

    // Zig twin of animation/common.c scene snapshots (slice 95).
    {
        const snap_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/animation/snapshot.zig"),
        });
        snap_mod.addImport("cc", compat_mod);
        const snap_obj = b.addObject(.{ .name = "acwm-animation-snapshot", .root_module = snap_mod });
        compositor.root_module.addObject(snap_obj);
    }

    // Zig twin of config/preset.c constants (slice 92).
    {
        const preset_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/preset.zig"),
        });
        preset_mod.addImport("cc", compat_mod);
        const preset_obj = b.addObject(.{ .name = "acwm-config-preset", .root_module = preset_mod });
        compositor.root_module.addObject(preset_obj);
    }

    // Zig twin of common/server.c listener table (slice 92).
    {
        const srv_opts = b.addOptions();
        srv_opts.addOption(bool, "xwayland", xwayland);
        const srv_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/common/server.zig"),
        });
        srv_mod.addImport("cc", compat_mod);
        srv_mod.addImport("build_options", srv_opts.createModule());
        const srv_obj = b.addObject(.{ .name = "acwm-server-data", .root_module = srv_mod });
        compositor.root_module.addObject(srv_obj);
    }

    // Zig twin of animation/client.c setup + effects (slice 87).
    {
        const aca_opts = b.addOptions();
        aca_opts.addOption(bool, "xwayland", xwayland);
        const aca_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/animation/client.zig"),
        });
        aca_mod.addImport("cc", compat_mod);
        aca_mod.addImport("build_options", aca_opts.createModule());
        const aca_obj = b.addObject(.{ .name = "acwm-animation-client", .root_module = aca_mod });
        compositor.root_module.addObject(aca_obj);
    }

    // Zig twin of the overview layout/packing (slice 86).
    {
        const ovl_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/layout/overview.zig"),
        });
        ovl_mod.addImport("cc", compat_mod);
        const ovl_obj = b.addObject(.{ .name = "acwm-layout-overview", .root_module = ovl_mod });
        compositor.root_module.addObject(ovl_obj);
    }

    // Zig twin of the X11 primary-output manager (slice 85).
    if (xwayland) {
        const xwp_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/manage/xwayland_primary.zig"),
        });
        xwp_mod.addImport("cc", compat_mod);
        const xwp_obj = b.addObject(.{ .name = "acwm-xwayland-primary", .root_module = xwp_mod });
        compositor.root_module.addObject(xwp_obj);
    }

    // Zig twin of main setup (slice 84).
    {
        const msu_opts = b.addOptions();
        msu_opts.addOption(bool, "xwayland", xwayland);
        const msu_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/main_setup.zig"),
        });
        msu_mod.addImport("cc", compat_mod);
        msu_mod.addImport("build_options", msu_opts.createModule());
        const msu_obj = b.addObject(.{ .name = "acwm-main-setup", .root_module = msu_mod });
        compositor.root_module.addObject(msu_obj);
    }

    // Zig twin of main runtime/orchestration (slice 83).
    {
        const mrt_opts = b.addOptions();
        mrt_opts.addOption(bool, "xwayland", xwayland);
        mrt_opts.addOption([]const u8, "version", version);
        const mrt_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/main_runtime.zig"),
        });
        mrt_mod.addImport("cc", compat_mod);
        mrt_mod.addImport("build_options", mrt_opts.createModule());
        const mrt_obj = b.addObject(.{ .name = "acwm-main-runtime", .root_module = mrt_mod });
        compositor.root_module.addObject(mrt_obj);
    }

    // Zig twin of the switcher (slice 82).
    {
        const sw_opts = b.addOptions();
        sw_opts.addOption(bool, "xwayland", xwayland);
        const sw_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/switcher/switcher.zig"),
        });
        sw_mod.addImport("cc", compat_mod);
        sw_mod.addImport("build_options", sw_opts.createModule());
        const sw_obj = b.addObject(.{ .name = "acwm-switcher", .root_module = sw_mod });
        compositor.root_module.addObject(sw_obj);
    }

    // Zig twin of overview (slice 81).
    {
        const ov_opts = b.addOptions();
        ov_opts.addOption(bool, "xwayland", xwayland);
        const ovm_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/overview/overview.zig"),
        });
        ovm_mod.addImport("cc", compat_mod);
        ovm_mod.addImport("build_options", ov_opts.createModule());
        const ovm_obj = b.addObject(.{ .name = "acwm-overview", .root_module = ovm_mod });
        compositor.root_module.addObject(ovm_obj);
    }

    // Zig twin of the SNI tray (slice 80).
    if (tray) {
        const tray_opts = b.addOptions();
        tray_opts.addOption(bool, "tray", tray);
        const tray_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/bar/tray.zig"),
        });
        tray_mod.addImport("cc", compat_mod);
        tray_mod.addImport("build_options", tray_opts.createModule());
        const tray_obj = b.addObject(.{ .name = "acwm-tray", .root_module = tray_mod });
        compositor.root_module.addObject(tray_obj);
    } else {
        const tray_stub_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/bar/tray_stub.zig"),
        });
        tray_stub_mod.addImport("cc", compat_mod);
        const tray_stub_obj = b.addObject(.{ .name = "acwm-tray-stub", .root_module = tray_stub_mod });
        compositor.root_module.addObject(tray_stub_obj);
    }

    // Zig twin of the built-in bar (slice 79).
    {
        const bar_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/bar/bar.zig"),
        });
        bar_mod.addImport("cc", compat_mod);
        const bar_obj = b.addObject(.{ .name = "acwm-bar", .root_module = bar_mod });
        compositor.root_module.addObject(bar_obj);
    }

    // Native in-process menu widget (bar/tray/dock/desktop popup menus).
    {
        const menu_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/bar/menu.zig"),
        });
        menu_mod.addImport("cc", compat_mod);
        const menu_obj = b.addObject(.{ .name = "acwm-menu", .root_module = menu_mod });
        compositor.root_module.addObject(menu_obj);
    }

    // Zig twin of text-input (slice 78).
    {
        const ti_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/ext-protocol/text_input.zig"),
        });
        ti_mod.addImport("cc", compat_mod);
        const ti_obj = b.addObject(.{ .name = "acwm-ext-text-input", .root_module = ti_mod });
        compositor.root_module.addObject(ti_obj);
    }

    // Zig twin of xdg-output (slice 77).
    {
        const xo_opts = b.addOptions();
        xo_opts.addOption(bool, "xwayland", xwayland);
        const xo_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/ext-protocol/xdg_output.zig"),
        });
        xo_mod.addImport("cc", compat_mod);
        xo_mod.addImport("build_options", xo_opts.createModule());
        const xo_obj = b.addObject(.{ .name = "acwm-ext-xdg-output", .root_module = xo_mod });
        compositor.root_module.addObject(xo_obj);
    }

    // Zig twin of ext-workspace and HDR (slice 76).
    {
        const ewh_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/ext-protocol/workspace_hdr.zig"),
        });
        ewh_mod.addImport("cc", compat_mod);
        const ewh_obj = b.addObject(.{ .name = "acwm-ext-workspace-hdr", .root_module = ewh_mod });
        compositor.root_module.addObject(ewh_obj);
    }

    // Zig twin of tearing/xdg-activation/foreign-toplevel (slice 75).
    {
        const ext_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/ext-protocol/protocol_small.zig"),
        });
        ext_mod.addImport("cc", compat_mod);
        const ext_obj = b.addObject(.{ .name = "acwm-ext-small", .root_module = ext_mod });
        compositor.root_module.addObject(ext_obj);
    }

    // Zig twin of pointer motion/resize/drag/focus/buttons (slice 74).
    {
        const ipi_opts = b.addOptions();
        ipi_opts.addOption(bool, "xwayland", xwayland);
        const ipi_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/input/pointer_input.zig"),
        });
        ipi_mod.addImport("cc", compat_mod);
        ipi_mod.addImport("build_options", ipi_opts.createModule());
        const ipi_obj = b.addObject(.{ .name = "acwm-pointer-input", .root_module = ipi_mod });
        compositor.root_module.addObject(ipi_obj);
    }

    // Zig twin of pointer constraints/configuration (slice 73).
    {
        const ipc_opts = b.addOptions();
        ipc_opts.addOption(bool, "xwayland", xwayland);
        const ipc_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/input/pointer_constraints.zig"),
        });
        ipc_mod.addImport("cc", compat_mod);
        ipc_mod.addImport("build_options", ipc_opts.createModule());
        const ipc_obj = b.addObject(.{ .name = "acwm-pointer-constraints", .root_module = ipc_mod });
        compositor.root_module.addObject(ipc_obj);
    }

    // Zig twin of keyboard handling (slice 72).
    {
        const ikb_opts = b.addOptions();
        ikb_opts.addOption(bool, "xwayland", xwayland);
        const ikb_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/input/keyboard.zig"),
        });
        ikb_mod.addImport("cc", compat_mod);
        ikb_mod.addImport("build_options", ikb_opts.createModule());
        const ikb_obj = b.addObject(.{ .name = "acwm-input-keyboard", .root_module = ikb_mod });
        compositor.root_module.addObject(ikb_obj);
    }

    // Zig twin of trackpad gestures (slice 71).
    {
        const itrp_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/input/trackpad.zig"),
        });
        itrp_mod.addImport("cc", compat_mod);
        const itrp_obj = b.addObject(.{ .name = "acwm-input-trackpad", .root_module = itrp_mod });
        compositor.root_module.addObject(itrp_obj);
    }

    // Zig twin of tablet input (slice 70).
    {
        const itab_opts = b.addOptions();
        itab_opts.addOption(bool, "xwayland", xwayland);
        const itab_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/input/tablet.zig"),
        });
        itab_mod.addImport("cc", compat_mod);
        itab_mod.addImport("build_options", itab_opts.createModule());
        const itab_obj = b.addObject(.{ .name = "acwm-input-tablet", .root_module = itab_mod });
        compositor.root_module.addObject(itab_obj);
    }

    // Zig twin of touch input (slice 69).
    {
        const itouch_opts = b.addOptions();
        itouch_opts.addOption(bool, "xwayland", xwayland);
        const itouch_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/input/touch.zig"),
        });
        itouch_mod.addImport("cc", compat_mod);
        itouch_mod.addImport("build_options", itouch_opts.createModule());
        const itouch_obj = b.addObject(.{ .name = "acwm-input-touch", .root_module = itouch_mod });
        compositor.root_module.addObject(itouch_obj);
    }

    // Zig twin of input device/switch handling (slice 68).
    {
        const idev_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/input/device.zig"),
        });
        idev_mod.addImport("cc", compat_mod);
        const idev_obj = b.addObject(.{ .name = "acwm-input-device", .root_module = idev_mod });
        compositor.root_module.addObject(idev_obj);
    }

    // Zig twin of the env/var/exec/exec_once/source directives (slice 17).
    const odi_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/option_directives.zig"),
    });
    odi_mod.addImport("cc", compat_mod);
    const odi_obj = b.addObject(.{ .name = "acwm-option-directives", .root_module = odi_mod });
    compositor.root_module.addObject(odi_obj);

    // Zig twin of key_mode + the bind branches (option_defs.c slice 18).
    const obi_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/config/option_bind.zig"),
    });
    obi_mod.addImport("cc", compat_mod);
    const obi_obj = b.addObject(.{ .name = "acwm-option-bind", .root_module = obi_mod });
    compositor.root_module.addObject(obi_obj);

    for (server_protos) |name| {
        const xml = serverProtoXml(b, wl_protocol_dir, name);
        const c_file = protos.gen(xml, name, true, false, "");
        compositor.root_module.addCSourceFile(.{ .file = c_file, .flags = &.{} });
    }
    compositor.root_module.addIncludePath(protos.gen_server.getDirectory());
    // C-variadic wrappers for the Zig log/util ports. Keeping them out of Zig
    // avoids std.lang.VaList, which LLVM rejects on aarch64.
    compositor.root_module.addCSourceFile(.{ .file = b.path("src/common/log_va.c"), .flags = &.{} });
    compositor.root_module.addCSourceFile(.{ .file = b.path("src/common/util_va.c"), .flags = &.{} });

    // scenefx must come first: it is a drop-in replacement for the scene API
    // and exports wlr_scene_* symbols too. If wlroots is listed first, calls
    // like wlr_scene_create bind to wlroots' smaller struct while calls like
    // wlr_scene_set_blur_data bind to scenefx's, and scenefx writes past the
    // allocation.
    applyPkgConfig(b, compositor, &.{ "scenefx-0.5", "wlroots-0.20", "wayland-server", "libinput", "xkbcommon", "wayland-client", "libpcre2-8", "pixman-1", "libcjson", "pangocairo", "libdrm" });
    compositor.root_module.linkSystemLibrary("m", .{});
    if (xwayland) applyPkgConfig(b, compositor, &.{ "xcb", "xcb-icccm", "xcb-randr" });
    if (tray) applyPkgConfig(b, compositor, &.{"libsystemd"});
    b.installArtifact(compositor);

    // ------------------------------------------------------------------
    // companions
    // ------------------------------------------------------------------
    // acwm-msg — native Zig Unix-socket client. No Wayland, no wlroots.
    const msg = b.addExecutable(.{
        .name = "acwm-msg",
        .root_module = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/client/msg.zig"),
        }),
    });
    b.installArtifact(msg);

    // acwm-nag — native Zig layer-shell notification client (C Wayland API).
    {
        const nag = b.addExecutable(.{
            .name = "acwm-nag",
            .root_module = b.createModule(.{
                .target = target,
                .optimize = optimize,
                .link_libc = true,
                .root_source_file = b.path("src/client/nag.zig"),
            }),
        });
        nag.root_module.addImport("client_ffi", client_ffi_mod);
        nag.root_module.addCSourceFile(.{ .file = layer_client_c, .flags = &.{} });
        nag.root_module.addCSourceFile(.{ .file = xdg_client_c, .flags = &.{} });
        nag.root_module.addIncludePath(client_protos.gen_client.getDirectory());
        applyPkgConfig(b, nag, &.{ "wayland-client", "pangocairo", "cairo", "xkbcommon" });
        b.installArtifact(nag);
    }

    // acwm-launch — native Zig app launcher (C Wayland API).
    {
        const launch = b.addExecutable(.{
            .name = "acwm-launch",
            .root_module = b.createModule(.{
                .target = target,
                .optimize = optimize,
                .link_libc = true,
                .root_source_file = b.path("src/client/launch.zig"),
            }),
        });
        launch.root_module.addImport("client_ffi", client_ffi_mod);
        launch.root_module.addCSourceFile(.{ .file = layer_client_c, .flags = &.{} });
        launch.root_module.addCSourceFile(.{ .file = xdg_client_c, .flags = &.{} });
        launch.root_module.addCSourceFile(.{ .file = ftl_client_c, .flags = &.{} });
        launch.root_module.addIncludePath(client_protos.gen_client.getDirectory());
        applyPkgConfig(b, launch, &.{ "wayland-client", "pangocairo", "cairo", "xkbcommon", "gdk-pixbuf-2.0" });
        b.installArtifact(launch);
    }

    // acwm-greeter — native Zig greetd client (C Wayland API).
    {
        const greeter = b.addExecutable(.{
            .name = "acwm-greeter",
            .root_module = b.createModule(.{
                .target = target,
                .optimize = optimize,
                .link_libc = true,
                .root_source_file = b.path("src/client/greeter.zig"),
            }),
        });
        greeter.root_module.addImport("client_ffi", client_ffi_mod);
        greeter.root_module.addCSourceFile(.{ .file = layer_client_c, .flags = &.{} });
        greeter.root_module.addCSourceFile(.{ .file = xdg_client_c, .flags = &.{} });
        greeter.root_module.addIncludePath(client_protos.gen_client.getDirectory());
        applyPkgConfig(b, greeter, &.{ "wayland-client", "pangocairo", "cairo", "xkbcommon", "libcjson" });
        b.installArtifact(greeter);
    }

    // acwm-portal — native Zig screenshot portal (requires libsystemd).
    if (tray) {
        const portal = b.addExecutable(.{
            .name = "acwm-portal",
            .root_module = b.createModule(.{
                .target = target,
                .optimize = optimize,
                .link_libc = true,
                .root_source_file = b.path("src/client/portal.zig"),
            }),
        });
        portal.root_module.addImport("wayland", wayland_client_mod);
        portal.root_module.addImport("client_ffi", client_ffi_mod);
        applyPkgConfig(b, portal, &.{ "wayland-client", "cairo", "libsystemd" });
        b.installArtifact(portal);

        // command (PATH-resolved) so no install-prefix substitution is
        // needed at configure time.
        const unit_in = root_dir.readFileAlloc(io, "assets/acwm-portal.service", b.allocator, Io.Limit.limited(1 << 16)) catch std.process.fatal("acwm build: failed to read assets/acwm-portal.service", .{});
        const unit_out = std.mem.replaceOwned(u8, b.allocator, unit_in, "@bindir@/", "") catch @panic("acwm build: out of memory templating the portal unit");
        const unit_gen = b.addWriteFiles().add("lib/systemd/user/acwm-portal.service", unit_out);
        b.getInstallStep().dependOn(&b.addInstallFile(unit_gen, "lib/systemd/user/acwm-portal.service").step);

        const alias_out = unit_out;
        const alias_gen = b.addWriteFiles().add("lib/systemd/user/dbus-org.freedesktop.impl.portal.desktop.acwm.service", alias_out);
        b.getInstallStep().dependOn(&b.addInstallFile(alias_gen, "lib/systemd/user/dbus-org.freedesktop.impl.portal.desktop.acwm.service").step);

        b.installFile("assets/org.freedesktop.impl.portal.desktop.acwm.service", "share/dbus-1/services/org.freedesktop.impl.portal.desktop.acwm.service");
        b.installFile("assets/acwm.portal", "share/xdg-desktop-portal/portals/acwm.portal");
    }

    // ------------------------------------------------------------------
    // man pages + data files
    // ------------------------------------------------------------------
    const wf_misc = b.addWriteFiles();
    const mans = [_][]const u8{ "acwm-portal", "acwm-msg", "acwm-nag", "acwm-launch", "acwm-greeter" };
    for (mans) |man| {
        const template = root_dir.readFileAlloc(
            io,
            b.fmt("assets/man/{s}.1", .{man}),
            b.allocator,
            Io.Limit.limited(1 << 16),
        ) catch std.process.fatal("acwm build: failed to read assets/man/{s}.1", .{man});
        const out = std.mem.replaceOwned(u8, b.allocator, template, "@VERSION@", version) catch @panic("acwm build: out of memory templating a man page");
        const gen = wf_misc.add(b.fmt("share/man/man1/{s}.1", .{man}), out);
        b.getInstallStep().dependOn(&b.addInstallFile(gen, b.fmt("share/man/man1/{s}.1", .{man})).step);
    }

    // Nothing consumes the generated scanner output at runtime; installing
    // it also breaks rpmbuild (an unpackaged file under %_datadir).
    b.installFile("assets/acwm.desktop", "share/wayland-sessions/acwm.desktop");
    b.installFile("assets/acwm-portals.conf", "share/xdg-desktop-portal/acwm-portals.conf");
    b.installFile("assets/config.conf", "etc/acwm/config.conf");
    b.installFile("assets/config.toml", "etc/acwm/config.toml");
    b.installFile("assets/acwm-session.target", "lib/systemd/user/acwm-session.target");
    {
        const launch_unit_in = root_dir.readFileAlloc(io, "assets/acwm-launch.service", b.allocator, Io.Limit.limited(1 << 16)) catch std.process.fatal("acwm build: failed to read assets/acwm-launch.service", .{});
        const launch_unit_out = std.mem.replaceOwned(u8, b.allocator, launch_unit_in, "@bindir@/", "") catch @panic("acwm build: out of memory templating the launcher unit");
        const launch_unit_gen = b.addWriteFiles().add("lib/systemd/user/acwm-launch.service", launch_unit_out);
        b.getInstallStep().dependOn(&b.addInstallFile(launch_unit_gen, "lib/systemd/user/acwm-launch.service").step);
    }

    // ------------------------------------------------------------------
    // test step — runs the Zig unit tests (stub-backed)
    // ------------------------------------------------------------------
    const test_step = b.step("test", "run zig tests");
    {
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/value_parse.zig"),
        });
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "value_parse_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/variable_expand.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "variable_expand_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/option_bar.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "option_bar_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // option_bind: binding_parse.c helpers stubbed with real headers.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/option_bind.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "option_bind_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    if (xwayland) {
        // xwayland primary manager: XCB/event-loop stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/manage/xwayland_primary.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-randr", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "xwayland_primary_stub");
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }

    {
        // animation/client.c setup + effects: scene/client stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/animation/client.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const aca_test_opts = b.addOptions();
        aca_test_opts.addOption(bool, "xwayland", xwayland);
        test_mod.addImport("build_options", aca_test_opts.createModule());
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "animation_client_stub");
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }

    {
        // overview layout: client/monitor and draw stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/layout/overview.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "layout_overview_stub");
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }

    {
        // main runtime: process/env/display stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/main_runtime.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const mr_test_opts = b.addOptions();
        mr_test_opts.addOption(bool, "xwayland", xwayland);
        mr_test_opts.addOption([]const u8, "version", version);
        test_mod.addImport("build_options", mr_test_opts.createModule());
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "main_runtime_stub");
        unit_tests.root_module.addCSourceFile(.{ .file = b.path("tests/support/va_die.c"), .flags = &.{} });
        unit_tests.root_module.addCSourceFile(.{ .file = b.path("tests/support/va_printf.c"), .flags = &.{} });
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // switcher: scene/client stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/switcher/switcher.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const sw_test_opts = b.addOptions();
        sw_test_opts.addOption(bool, "xwayland", xwayland);
        test_mod.addImport("build_options", sw_test_opts.createModule());
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "switcher_stub");
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // overview: scene/client stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/overview/overview.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const ov_test_opts = b.addOptions();
        ov_test_opts.addOption(bool, "xwayland", xwayland);
        test_mod.addImport("build_options", ov_test_opts.createModule());
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "overview_stub");
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    if (tray) {
        // tray: sd-bus/cairo/scene stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/bar/tray.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm", "libdrm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        for (pkgIncludes(b, &.{"libsystemd"})) |dir| test_mod.addIncludePath(.{ .cwd_relative = dir });
        const tray_test_opts = b.addOptions();
        tray_test_opts.addOption(bool, "tray", tray);
        test_mod.addImport("build_options", tray_test_opts.createModule());
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "tray_stub");
        unit_tests.root_module.addCSourceFile(.{ .file = b.path("tests/support/va_die.c"), .flags = &.{} });
        unit_tests.root_module.addCSourceFile(.{ .file = b.path("tests/support/va_sdbus.c"), .flags = &.{} });
        const tvt_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/bar/tray_vtable.zig"),
        });
        tvt_mod.addImport("cc", compat_mod);
        const tvt_obj = b.addObject(.{ .name = "acwm-tray-vtable-test", .root_module = tvt_mod });
        unit_tests.root_module.addObject(tvt_obj);
        applyPkgConfig(b, unit_tests, &.{ "wayland-server", "libsystemd" });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // bar: tray/scene/jump-label stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/bar/bar.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "bar_stub");
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // text-input: input-method/text-input/popup stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/ext-protocol/text_input.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "text_input_stub");
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // xdg-output: resource/output/send stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/ext-protocol/xdg_output.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        const xo_opts = b.addOptions();
        xo_opts.addOption(bool, "xwayland", xwayland);
        test_mod.addImport("build_options", xo_opts.createModule());
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        const stub_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("tests/xdg_output_stub.zig"),
        });
        stub_mod.addImport("cc", compat_mod);
        const stub_obj = b.addObject(.{ .name = "acwm-xdg-output-stub", .root_module = stub_mod });
        unit_tests.root_module.addObject(stub_obj);
        unit_tests.root_module.addCSourceFile(.{ .file = b.path("tests/support/va_error.c"), .flags = &.{} });
        unit_tests.root_module.addCSourceFile(.{ .file = b.path("tests/support/xdg_output_va.c"), .flags = &.{} });
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // ext workspaces/HDR: workspace/output-state stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/ext-protocol/workspace_hdr.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "workspace_hdr_stub");
        applyPkgConfig(b, unit_tests, &.{ "wayland-server", "pixman-1" });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // ext protocols: tearing/activation/foreign-toplevel stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/ext-protocol/protocol_small.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "ext_small_stub");
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // pointer input: resize/drag/focus/button stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/input/pointer_input.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const pi_opts = b.addOptions();
        pi_opts.addOption(bool, "xwayland", xwayland);
        test_mod.addImport("build_options", pi_opts.createModule());
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "pointer_input_stub");
        applyPkgConfig(b, unit_tests, &.{ "wayland-server", "pixman-1" });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // pointer constraints: cursor/constraint/libinput stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/input/pointer_constraints.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const pc_opts = b.addOptions();
        pc_opts.addOption(bool, "xwayland", xwayland);
        test_mod.addImport("build_options", pc_opts.createModule());
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "pointer_constraints_stub");
        applyPkgConfig(b, unit_tests, &.{ "wayland-server", "pixman-1" });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // keyboard: xkb/keyboard/seat/inhibitor stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/input/keyboard.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const kb_opts = b.addOptions();
        kb_opts.addOption(bool, "xwayland", xwayland);
        test_mod.addImport("build_options", kb_opts.createModule());
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "keyboard_stub");
        unit_tests.root_module.addCSourceFile(.{ .file = b.path("tests/support/va_die.c"), .flags = &.{} });
        applyPkgConfig(b, unit_tests, &.{ "wayland-server", "xkbcommon" });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // trackpad gestures: action/cursor/animation stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/input/trackpad.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "trackpad_stub");
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // tablet input: tablet-v2/cursor/pad stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/input/tablet.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const tab_opts = b.addOptions();
        tab_opts.addOption(bool, "xwayland", xwayland);
        test_mod.addImport("build_options", tab_opts.createModule());
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "tablet_stub");
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // touch input: cursor/seat/surface stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/input/touch.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const tch_opts = b.addOptions();
        tch_opts.addOption(bool, "xwayland", xwayland);
        test_mod.addImport("build_options", tch_opts.createModule());
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "touch_stub");
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // input device/switch: libinput/capability/creator stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/input/device.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "input_device_stub");
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // client group/decorations: chain/bar/monitor stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/manage/client_group.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "client_group_stub");
        applyPkgConfig(b, unit_tests, &.{ "wayland-server", "xcb" });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    if (xwayland) {
        // client xwayland: coordinate/handler stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/manage/client_xwayland.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const cxw_test_opts = b.addOptions();
        cxw_test_opts.addOption(bool, "xwayland", xwayland);
        test_mod.addImport("build_options", cxw_test_opts.createModule());
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "client_xwayland_stub");
        applyPkgConfig(b, unit_tests, &.{ "wayland-server", "xcb" });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // client transitions: mode/scratchpad/replace stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/manage/client_transition.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "client_transition_stub");
        applyPkgConfig(b, unit_tests, &.{ "wayland-server", "xcb" });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // client focus/view: pointer/scene/tag stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/manage/client_view.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "client_view_stub");
        applyPkgConfig(b, unit_tests, &.{ "wayland-server", "xcb" });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // client lifecycle: scene/request side-effect stubs.
        const cli_test_opts = b.addOptions();
        cli_test_opts.addOption(bool, "xwayland", xwayland);
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/manage/client_lifecycle.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addImport("build_options", cli_test_opts.createModule());
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "client_lifecycle_stub");
        applyPkgConfig(b, unit_tests, &.{ "wayland-server", "xcb" });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // client geometry/init: surface/scene/rule stubs.
        const cin_test_opts = b.addOptions();
        cin_test_opts.addOption(bool, "xwayland", xwayland);
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/manage/client_init.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addImport("build_options", cin_test_opts.createModule());
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "client_init_stub");
        applyPkgConfig(b, unit_tests, &.{ "wayland-server", "xcb" });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // client rules/snap: rule/placement side-effect stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/manage/client_rules.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "client_rules_stub");
        applyPkgConfig(b, unit_tests, &.{ "wayland-server", "xcb" });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // client lookup/direction/stack: query/role stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/manage/client_lookup.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "client_lookup_stub");
        applyPkgConfig(b, unit_tests, &.{ "wayland-server", "xcb" });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // client size/state: scene/xwayland/role stubs.
        const cst_test_opts = b.addOptions();
        cst_test_opts.addOption(bool, "xwayland", xwayland);
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/manage/client_state.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addImport("build_options", cst_test_opts.createModule());
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "client_state_stub");
        applyPkgConfig(b, unit_tests, &.{ "wayland-server", "xcb" });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // client basic helpers: surface/role/state stubs.
        const cb_test_opts = b.addOptions();
        cb_test_opts.addOption(bool, "xwayland", xwayland);
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/manage/client_basic.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addImport("build_options", cb_test_opts.createModule());
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "xcb", "xcb-icccm" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "client_basic_stub");
        applyPkgConfig(b, unit_tests, &.{ "wayland-server", "xcb" });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // monitor creation: output state/scene/config stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/manage/monitor_new.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "monitor_new_stub");
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // monitor layout/manager/frame: layout+config+drawing stubs.
        const xw_test_opts = b.addOptions();
        xw_test_opts.addOption(bool, "xwayland", xwayland);
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/manage/monitor_ops.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addImport("build_options", xw_test_opts.createModule());
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "monitor_ops_stub");
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // monitor output lifecycle: teardown/frame/renderer stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/manage/monitor_lifecycle.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "monitor_lifecycle_stub");
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // monitor output commit/ICC/rules: output state side-effect stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/manage/monitor_output.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "monitor_output_stub");
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // monitor query/tag helpers: layout/scene side-effect stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/manage/monitor_query.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "monitor_query_stub");
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // layer-shell management: scene/popup/bar side-effect stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/manage/layer.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "manage_layer_stub");
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // layer animations: scene/curve/time side-effect stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/animation/layer.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "animation_layer_stub");
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // misc protocol/utility handlers: wlroots/scene side-effect stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/manage/misc.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "misc_stub");
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // clipboard persistence: data-source/event-loop stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/manage/clipboard.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "clipboard_stub");
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // built-in idle: timer/notifier/spawn recorders.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/manage/idle.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "idle_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // tab chain/strip manager: scene/bar side-effect stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/manage/tab.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "tab_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // animation curves: real libc, frame scheduling stubbed.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/animation/common.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "animation_common_stub");
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // tag animation state: side-effect stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/animation/tag.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "animation_tag_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // dim node: real cairo, fake scene graph.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/draw/dim-node.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        const stub_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("tests/dim_node_stub.zig"),
        });
        stub_mod.addImport("cc", compat_mod);
        const stub_obj = b.addObject(.{ .name = "acwm-dim-node-stub", .root_module = stub_mod });
        unit_tests.root_module.addObject(stub_obj);
        applyPkgConfig(b, unit_tests, &.{ "cairo", "pangocairo" });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // scene-node payloads and hit testing: fake scene graph.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/common/scene_node.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "scene_node_stub");
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // common utilities: real pcre2/wayland list, logging stubbed.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/common/util.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        // util.zig is the test root; its C-variadic entry points come from
        // util_va.c so no Zig VaList is involved.
        unit_tests.root_module.addCSourceFile(.{ .file = b.path("src/common/util_va.c"), .flags = &.{} });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "util_stub");
        applyPkgConfig(b, unit_tests, &.{ "libpcre2-8", "wayland-server" });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // bind overview/keyboard-layout cluster.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/dispatch/bind_overview.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "bind_overview_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // bind tail cluster: monitors/scroller/dwindle/reload.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/dispatch/bind_tail.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "bind_tail_stub");
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // bind view-shift/zoom/option cluster.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/dispatch/bind_view.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "bind_view_stub");
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // bind smart-move/spawn/layout-cycle cluster.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/dispatch/bind_move.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "bind_move_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // bind layout/gap/proportion cluster: recorded stubs + layouts table.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/dispatch/bind_layout.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "bind_layout_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // bind focus/group cluster: recorded side-effect stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/dispatch/bind_focus.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "bind_focus_stub");
        applyPkgConfig(b, unit_tests, &.{"wayland-server"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // bind tag/view cluster: recorded side-effect stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/dispatch/bind_tagview.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "bind_tagview_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // text nodes: real cairo/pango/wlroots/scenefx scene graph.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/draw/text-node.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "text_node_stub");
        applyPkgConfig(b, unit_tests, &.{ "cairo", "pangocairo" });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // TOML parser: callback recorder stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/toml_parse.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "toml_parse_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // arrange resize/drag family: counters + scroller state stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/layout/arrange_resize.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "layout_resize_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // arrange hub: layout table + tag/pre-arrange passes, hooks stubbed.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/layout/arrange.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "layout_arrange_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // scroller layout family: state machine + layout recorders.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/layout/scroll.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "layout_scroll_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // horizontal layout family: geometry + resize recorder.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/layout/horizontal.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "layout_vertical_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // dwindle tree: pure tree ops + resize/arrange recorders.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/layout/dwindle.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "layout_dwindle_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // vertical layout family: pure geometry + resize recorder.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/layout/vertical.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "layout_vertical_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // ipc_server: real sockets/cJSON, builder + watch objects, stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/ipc/ipc_server.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addImport("build_options", ipc_ver.createModule());
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "ipc_watch_stub");
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "ipc_server_stub");
        unit_tests.root_module.addObject(ib_obj);
        unit_tests.root_module.addObject(iw_obj);
        applyPkgConfig(b, unit_tests, &.{ "libcjson", "wlroots-0.20", "libinput", "wayland-server", "pixman-1" });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // ipc_watch: sockets + real libcjson, helper stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/ipc/ipc_watch.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "ipc_watch_stub");
        unit_tests.root_module.addObject(ib_obj); // builder implementations
        applyPkgConfig(b, unit_tests, &.{"libcjson"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // ipc_builders: real libcjson + helper stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/ipc/ipc_builders.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "ipc_builders_stub");
        applyPkgConfig(b, unit_tests, &.{"libcjson"});
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // watcher: config/reload/path stubs, real inotify.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/watcher.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "watcher_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // reapply: acwm + wlr stubs and data symbols.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/reapply.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput", "libcjson", "libudev" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "reapply_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // cleanup: server + keymap teardown stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/cleanup.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "cleanup_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // load: xkb/parser/lifecycle/conflict/nag stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/load.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addImport("build_options", sysconfdir_opts.createModule());
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "load_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // binding_parse: xkb + dispatch + value_parse stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/binding_parse.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "binding_parse_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // error_nag: server global + wayland/string_printf/store stubs.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/error_nag.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "error_nag_stub");
        unit_tests.root_module.addCSourceFile(.{ .file = b.path("tests/support/va_die.c"), .flags = &.{} });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // option_defaults: config global + parse_option/expand stubbed.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/option_defaults.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        test_mod.addIncludePath(b.path("."));
        for (pkgIncludes(b, &.{ "wlroots-0.20", "scenefx-0.5", "xkbcommon", "pangocairo", "cairo", "wayland-server", "pixman-1", "libinput" })) |dir| {
            test_mod.addIncludePath(.{ .cwd_relative = dir });
        }
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "option_defaults_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // option_directives: var/config-file hooks stubbed (HOME is real).
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/option_directives.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "option_directives_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // option_device_rule: trim + error recorder (monitor-rule stub).
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/option_device_rule.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "option_monitor_rule_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // option_window_rule: trim/anim/tags/mod/key stubbed.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/option_window_rule.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "option_window_rule_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // option_rules (tag/layer): trim + animation_type stubbed.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/option_rules.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "option_rules_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // option_monitor_rule: trim_whitespace stubbed; error recorder.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/option_monitor_rule.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "option_monitor_rule_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // option_array: sanitize_string is stubbed; strtok/sscanf are real.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/option_array.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "option_array_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // option_jumplabel: colors need the parse_color/convert stub.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/option_jumplabel.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "option_bar_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // option_gaps: no C stub needed (libc + cc types only).
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/option_gaps.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // option_misc: no C stub needed (libc + cc types only).
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/option_misc.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // option_scroller: no C stub needed (libc + cc types only).
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/option_scroller.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // option_animation: curve/type parsers come from value_parse; stub
        // them plus the error recorder.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/option_animation.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "option_animation_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // option_device: no C stub needed (libc + cc types only).
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/option_device.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // option_visuals: colors need the parse_color/convert stub.
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/option_visuals.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "option_bar_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // option_input: no C stub needed (libc + cc types only).
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/option_input.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // option_layout: no C stub needed (libc + cc types only).
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/option_layout.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // option_session: no C stub needed (libc + cc types only).
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/option_session.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/conflict_check.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        addZigStub(b, target, optimize, compat_mod, c_mod, unit_tests, "conflict_check_stub");
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }
    {
        // error_store does its own tmpdir/env manipulation; no C stub is
        // needed (pure libc + cc types).
        const test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/config/error_store.zig"),
        });
        test_mod.addImport("cc", compat_mod);
        const unit_tests = b.addTest(.{ .root_module = test_mod });
        const run_tests = b.addRunArtifact(unit_tests);
        test_step.dependOn(&run_tests.step);
    }

    {
        // acwm-greeter protocol/UI tests (greetd framing, auth state machine,
        // start_session request). Uses the same generated client bindings as
        // the greeter binary.
        const greeter_test_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .root_source_file = b.path("src/client/greeter.zig"),
        });
        greeter_test_mod.addImport("client_ffi", client_ffi_mod);
        greeter_test_mod.addCSourceFile(.{ .file = layer_client_c, .flags = &.{} });
        greeter_test_mod.addCSourceFile(.{ .file = xdg_client_c, .flags = &.{} });
        greeter_test_mod.addIncludePath(client_protos.gen_client.getDirectory());
        const greeter_tests = b.addTest(.{ .root_module = greeter_test_mod });
        applyPkgConfig(b, greeter_tests, &.{ "wayland-client", "pangocairo", "cairo", "xkbcommon", "libcjson" });
        const run_greeter_tests = b.addRunArtifact(greeter_tests);
        test_step.dependOn(&run_greeter_tests.step);
        const greeter_test_step = b.step("greeter-test", "run acwm-greeter protocol tests");
        greeter_test_step.dependOn(&run_greeter_tests.step);
    }

    // ------------------------------------------------------------------
    // headless integration smoke test (ROADMAP Phase 1)
    // ------------------------------------------------------------------
    {
        const headless = b.addSystemCommand(&.{"bash"});
        headless.addFileArg(b.path("tests/integration/headless-smoke.sh"));
        headless.addArtifactArg(compositor);
        headless.addArtifactArg(msg);
        headless.has_side_effects = true;
        const headless_step = b.step("headless-test", "boot acwm on the headless backend and drive it over IPC");
        headless_step.dependOn(&headless.step);
    }
}
