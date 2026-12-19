//! acwm-portal: screenshot portal backend for acwm.
//!
//! Native Zig port of acwm-portal/acwm-portal.c. Runs a session-bus service
//! implementing org.freedesktop.impl.portal.Screenshot and captures the
//! output under the pointer through zwlr_screencopy_v1.

const std = @import("std");
const wayland = @import("wayland");
const wl = wayland.client.wl;
const zwlr = wayland.client.zwlr;
const c = @import("client_ffi");

const allocator = std.heap.c_allocator;

const portal_dbus_name = "org.freedesktop.impl.portal.desktop.acwm";
const portal_object_path = "/org/freedesktop/portal/desktop";
const screenshot_iface = "org.freedesktop.impl.portal.Screenshot";

const response_ok: c_uint = 0;
const response_error: c_uint = 2;

const PortalOutput = struct {
    wl_output: *wl.Output,
    global_name: u32,
    width: i32 = 0,
    height: i32 = 0,
    name: [64]u8 = @splat(0),
    geometry_done: bool = false,
};

const Capture = struct {
    width: i32 = 0,
    height: i32 = 0,
    stride: i32 = 0,
    format: wl.Shm.Format = .argb8888,
    ready: bool = false,
    failed: bool = false,
    y_invert: bool = false,
    fd: c_int = -1,
    size: usize = 0,
    data: ?[]align(std.heap.page_size_min) u8 = null,
    pool: ?*wl.ShmPool = null,
    buffer: ?*wl.Buffer = null,
    frame: ?*zwlr.ScreencopyFrameV1 = null,
};

var display: ?*wl.Display = null;
var registry: ?*wl.Registry = null;
var shm: ?*wl.Shm = null;
var screencopy_manager: ?*zwlr.ScreencopyManagerV1 = null;
var outputs: std.ArrayList(*PortalOutput) = .empty;
var capture: Capture = .{};

fn outputListener(output: *wl.Output, event: wl.Output.Event, data: *PortalOutput) void {
    _ = output;
    switch (event) {
        .geometry => |g| {
            _ = g;
        },
        .mode => |m| {
            if (m.flags.current) {
                data.width = m.width;
                data.height = m.height;
            }
        },
        .done => data.geometry_done = true,
        .scale => {},
        .name => |n| {
            const s = std.mem.span(@as([*:0]const u8, n.name));
            const len = @min(s.len, data.name.len - 1);
            @memcpy(data.name[0..len], s[0..len]);
            data.name[len] = 0;
        },
        .description => {},
    }
}

fn registryListener(reg: *wl.Registry, event: wl.Registry.Event, data: *u8) void {
    _ = data;
    switch (event) {
        .global => |global| {
            const iface = std.mem.span(global.interface);
            if (std.mem.eql(u8, iface, std.mem.span(wl.Output.interface.name))) {
                const version = @min(global.version, 4);
                const output = reg.bind(global.name, wl.Output, version) catch return;
                const out = allocator.create(PortalOutput) catch return;
                out.* = .{ .wl_output = output, .global_name = global.name };
                output.setListener(*PortalOutput, outputListener, out);
                outputs.append(allocator, out) catch {
                    allocator.destroy(out);
                    return;
                };
            } else if (std.mem.eql(u8, iface, std.mem.span(wl.Shm.interface.name))) {
                shm = reg.bind(global.name, wl.Shm, 1) catch null;
            } else if (std.mem.eql(u8, iface, std.mem.span(zwlr.ScreencopyManagerV1.interface.name))) {
                const version = @min(global.version, 3);
                screencopy_manager = reg.bind(global.name, zwlr.ScreencopyManagerV1, version) catch null;
            }
        },
        .global_remove => {},
    }
}

fn captureReset() void {
    if (capture.frame) |frame| frame.destroy();
    if (capture.buffer) |buffer| buffer.destroy();
    if (capture.pool) |pool| pool.destroy();
    if (capture.data) |data| std.posix.munmap(data);
    if (capture.fd >= 0) _ = c.close(capture.fd);
    capture = .{};
}

fn frameListener(frame: *zwlr.ScreencopyFrameV1, event: zwlr.ScreencopyFrameV1.Event, data: *Capture) void {
    _ = frame;
    switch (event) {
        .buffer => |b| {
            data.format = b.format;
            data.width = @intCast(b.width);
            data.height = @intCast(b.height);
            data.stride = @intCast(b.stride);
        },
        .flags => |f| data.y_invert = f.flags.y_invert,
        .ready => data.ready = true,
        .failed => data.failed = true,
        .damage => {},
        .linux_dmabuf => {},
        .buffer_done => {
            if (data.width <= 0 or data.height <= 0 or data.stride <= 0) {
                data.failed = true;
                return;
            }
            const size: usize = @as(usize, @intCast(data.stride)) * @as(usize, @intCast(data.height));
            const fd = c.memfd_create("acwm-portal-screenshot", 0);
            if (fd < 0 or c.ftruncate(fd, @intCast(size)) < 0) {
                data.failed = true;
                return;
            }
            data.fd = fd;
            data.size = size;
            data.data = std.posix.mmap(
                null,
                size,
                .{ .READ = true, .WRITE = true },
                .{ .TYPE = .SHARED },
                fd,
                0,
            ) catch {
                data.failed = true;
                return;
            };
            const shm_obj = shm orelse {
                data.failed = true;
                return;
            };
            data.pool = shm_obj.createPool(fd, @intCast(size)) catch {
                data.failed = true;
                return;
            };
            data.buffer = data.pool.?.createBuffer(
                0,
                data.width,
                data.height,
                data.stride,
                data.format,
            ) catch {
                data.failed = true;
                return;
            };
            data.frame.?.copy(data.buffer.?);
        },
    }
}

fn waylandConnect() bool {
    display = wl.Display.connect(null) catch return false;
    outputs.clearRetainingCapacity();
    registry = display.?.getRegistry() catch return false;
    var unused: u8 = 0;
    registry.?.setListener(*u8, registryListener, &unused);

    if (display.?.roundtrip() != .SUCCESS or display.?.roundtrip() != .SUCCESS)
        return false;

    return shm != null and screencopy_manager != null and outputs.items.len != 0;
}

fn waylandDisconnect() void {
    for (outputs.items) |out| {
        out.wl_output.destroy();
        allocator.destroy(out);
    }
    outputs.clearRetainingCapacity();
    if (screencopy_manager) |manager| manager.destroy();
    if (shm) |shm_obj| shm_obj.destroy();
    if (registry) |reg| reg.destroy();
    if (display) |disp| disp.disconnect();
    display = null;
    registry = null;
    shm = null;
    screencopy_manager = null;
}

fn captureRun(out: *PortalOutput) bool {
    captureReset();
    const manager = screencopy_manager orelse return false;
    capture.frame = manager.captureOutput(1, out.wl_output) catch return false;
    capture.frame.?.setListener(*Capture, frameListener, &capture);

    while (!capture.ready and !capture.failed) {
        if (display.?.dispatch() != .SUCCESS) return false;
    }
    return capture.ready;
}

fn ipcGetCursorMonitor(buf: []u8) ?[]const u8 {
    const sig_raw = c.getenv("ACWM_INSTANCE_SIGNATURE");
    if (sig_raw == null) return null;
    const sig = std.mem.span(@as([*:0]const u8, @ptrCast(sig_raw)));
    if (sig.len == 0) return null;

    var addr: c.struct_sockaddr_un = std.mem.zeroes(c.struct_sockaddr_un);
    addr.sun_family = c.AF_UNIX;
    const path = sig;
    if (path.len >= addr.sun_path.len) return null;
    @memcpy(addr.sun_path[0..path.len], path);
    addr.sun_path[path.len] = 0;

    const fd = c.socket(c.AF_UNIX, c.SOCK_STREAM | c.SOCK_CLOEXEC, 0);
    if (fd < 0) return null;
    defer _ = c.close(fd);
    if (c.connect(fd, .{ .__sockaddr__ = @ptrCast(&addr) }, @sizeOf(c.struct_sockaddr_un)) < 0) return null;

    const cmd = "get cursorpos\n";
    if (c.send(fd, cmd, cmd.len, c.MSG_NOSIGNAL) < 0) return null;

    var got: usize = 0;
    while (got < buf.len - 1) {
        const n = c.recv(fd, buf.ptr + got, buf.len - 1 - got, 0);
        if (n <= 0) break;
        got += @intCast(n);
        if (std.mem.findScalar(u8, buf[0..got], '\n') != null) break;
    }
    buf[got] = 0;
    const text = buf[0..got];

    const parsed = std.json.parseFromSlice(std.json.Value, allocator, text, .{}) catch return null;
    defer parsed.deinit();
    const monitor = parsed.value.object.get("monitor") orelse return null;
    if (monitor != .string) return null;
    const name = monitor.string;
    if (name.len == 0) return null;
    // `buf` is still owned by the caller; copy the name into the front.
    // The compositor controls the name, so bound it instead of trusting
    // that it fits the 64-byte buffer.
    const n = @min(name.len, buf.len - 1);
    @memcpy(buf[0..n], name[0..n]);
    buf[n] = 0;
    return buf[0..n];
}

fn pickOutput() ?*PortalOutput {
    var monitor_buf: [64]u8 = undefined;
    var preferred: ?[]const u8 = null;
    const preferred_raw = c.getenv("ACWM_PORTAL_OUTPUT");
    if (preferred_raw != null) {
        const v = std.mem.span(@as([*:0]const u8, @ptrCast(preferred_raw)));
        if (v.len != 0) preferred = v;
    }
    if (preferred == null) {
        preferred = ipcGetCursorMonitor(&monitor_buf) orelse return null;
    }
    for (outputs.items) |out| {
        const name = std.mem.sliceTo(&out.name, 0);
        if (name.len != 0 and std.mem.eql(u8, name, preferred.?))
            return out;
    }
    return null;
}

fn captureToFile(path: [:0]const u8) bool {
    if (!waylandConnect()) {
        std.debug.print("acwm-portal: no usable Wayland display\n", .{});
        return false;
    }
    defer waylandDisconnect();
    // LIFO: this runs before waylandDisconnect. Without it the frame,
    // buffer and pool proxies freed by display.disconnect() stayed in
    // `capture`, and the next request's captureReset() destroyed memory
    // that was already free.
    defer captureReset();

    const out = pickOutput() orelse {
        std.debug.print("acwm-portal: no output to capture\n", .{});
        return false;
    };
    if (!captureRun(out)) {
        std.debug.print("acwm-portal: capture failed on {s}\n", .{std.mem.sliceTo(&out.name, 0)});
        return false;
    }

    // Cairo ARGB32 expects B,G,R,A byte order on little-endian. wl_shm
    // buffer formats follow DRM fourcc ordering, so XRGB/XBGR need their
    // unused alpha byte filled and XBGR/ABGR need R and B swapped.
    const swap_rb = capture.format == .xbgr8888 or capture.format == .abgr8888;
    const fill_alpha = capture.format == .xrgb8888 or capture.format == .xbgr8888;
    if (capture.format != .argb8888 and capture.format != .xrgb8888 and
        capture.format != .abgr8888 and capture.format != .xbgr8888)
    {
        std.debug.print("acwm-portal: unsupported buffer format {d}\n", .{@backingInt(capture.format)});
        return false;
    }
    if (swap_rb or fill_alpha) {
        var y: i32 = 0;
        while (y < capture.height) : (y += 1) {
            const row = capture.data.?.ptr + @as(usize, @intCast(y)) * @as(usize, @intCast(capture.stride));
            var x: i32 = 0;
            while (x < capture.width) : (x += 1) {
                const px = row + @as(usize, @intCast(x)) * 4;
                if (swap_rb) {
                    const tmp = px[0];
                    px[0] = px[2];
                    px[2] = tmp;
                }
                if (fill_alpha) px[3] = 0xff;
            }
        }
    }

    var data_ptr: [*c]u8 = @ptrCast(capture.data.?.ptr);
    var stride = capture.stride;
    if (capture.y_invert) {
        data_ptr += @as(usize, @intCast(capture.height - 1)) * @as(usize, @intCast(capture.stride));
        stride = -capture.stride;
    }

    const surface = c.cairo_image_surface_create_for_data(
        data_ptr,
        c.CAIRO_FORMAT_ARGB32,
        capture.width,
        capture.height,
        stride,
    );
    if (surface == null) {
        std.debug.print("acwm-portal: failed to create cairo surface\n", .{});
        return false;
    }
    defer c.cairo_surface_destroy(surface);

    if (c.cairo_surface_write_to_png(surface, path.ptr) != c.CAIRO_STATUS_SUCCESS) {
        std.debug.print("acwm-portal: failed to write {s}\n", .{path});
        return false;
    }
    return true;
}

fn screenshotToUri() ?[:0]u8 {
    const runtime_raw = c.getenv("XDG_RUNTIME_DIR");
    if (runtime_raw == null) {
        std.debug.print("acwm-portal: XDG_RUNTIME_DIR not set\n", .{});
        return null;
    }
    const runtime = std.mem.span(@as([*:0]const u8, @ptrCast(runtime_raw)));
    var dir_buf: [std.Io.Dir.max_path_bytes]u8 = undefined;
    const dir = std.mem.printSentinel(&dir_buf, "{s}/acwm-portal", .{runtime}, 0) catch return null;
    _ = c.mkdir(dir.ptr, 0o700);

    var file_buf: [std.Io.Dir.max_path_bytes]u8 = undefined;
    const file = std.mem.printSentinel(
        &file_buf,
        "{s}/screenshot-{d}-{d}.png",
        .{ std.mem.span(dir.ptr), c.time(null), c.getpid() },
        0,
    ) catch return null;

    if (!captureToFile(file)) return null;
    return allocator.printSentinel("file://{s}", .{std.mem.span(file.ptr)}, 0) catch null;
}

const Vtable = extern struct {
    type: u8,
    flags: [7]u8,
    x: extern union {
        start: extern struct {
            element_size: usize,
            features: u64,
            format_ref: *const c_uint,
        },
        end: extern struct {
            reserved: usize,
        },
        method: extern struct {
            member: [*:0]const u8,
            signature: [*:0]const u8,
            result: [*:0]const u8,
            handler: c.sd_bus_message_handler_t,
            offset: usize,
            names: ?[*:0]const u8,
        },
        property: extern struct {
            member: [*:0]const u8,
            signature: [*:0]const u8,
            get: c.sd_bus_property_get_t,
            set: c.sd_bus_property_set_t,
            offset: usize,
        },
    },
};

fn methodScreenshot(m: ?*c.sd_bus_message, userdata: ?*anyopaque, ret_error: [*c]c.sd_bus_error) callconv(.c) c_int {
    _ = userdata;
    _ = ret_error;
    var handle: ?[*:0]const u8 = null;
    var app_id: ?[*:0]const u8 = null;
    var parent: ?[*:0]const u8 = null;
    var r = c.sd_bus_message_read(m, "oss", &handle, &app_id, &parent);
    if (r < 0) return r;
    r = c.sd_bus_message_skip(m, "a{sv}");
    if (r < 0) return r;

    _ = &handle;
    const uri = screenshotToUri();
    defer if (uri) |u| allocator.free(u);

    var reply: ?*c.sd_bus_message = null;
    r = c.sd_bus_message_new_method_return(m, &reply);
    if (r < 0) return r;
    defer _ = c.sd_bus_message_unref(reply);

    // org.freedesktop.impl.portal.Screenshot.Screenshot returns
    // (u response, a{sv} results). The request object path is an input
    // handle; it must not be echoed in the reply.
    r = c.sd_bus_message_append(reply, "u", @as(c_uint, if (uri != null) response_ok else response_error));
    if (r >= 0) {
        r = c.sd_bus_message_open_container(reply, c.SD_BUS_TYPE_ARRAY, "{sv}");
        if (r >= 0 and uri != null) {
            r = c.sd_bus_message_open_container(reply, c.SD_BUS_TYPE_DICT_ENTRY, "sv");
            if (r >= 0) r = c.sd_bus_message_append(reply, "s", "uri");
            if (r >= 0) r = c.sd_bus_message_open_container(reply, c.SD_BUS_TYPE_VARIANT, "s");
            if (r >= 0) r = c.sd_bus_message_append(reply, "s", uri.?.ptr);
            if (r >= 0) r = c.sd_bus_message_close_container(reply);
            if (r >= 0) r = c.sd_bus_message_close_container(reply);
        }
        if (r >= 0) r = c.sd_bus_message_close_container(reply);
    }
    if (r >= 0) r = c.sd_bus_send(null, reply, null);
    return if (r < 0) r else 1;
}

fn methodPickColor(m: ?*c.sd_bus_message, userdata: ?*anyopaque, ret_error: [*c]c.sd_bus_error) callconv(.c) c_int {
    _ = userdata;
    _ = ret_error;
    var handle: ?[*:0]const u8 = null;
    var app_id: ?[*:0]const u8 = null;
    var parent: ?[*:0]const u8 = null;
    var r = c.sd_bus_message_read(m, "oss", &handle, &app_id, &parent);
    if (r < 0) return r;
    r = c.sd_bus_message_skip(m, "a{sv}");
    if (r < 0) return r;

    // PickColor is part of Screenshot interface version 2. The interactive
    // color picker is not implemented yet; return a clean error response
    // instead of an unknown-method failure.
    var reply: ?*c.sd_bus_message = null;
    r = c.sd_bus_message_new_method_return(m, &reply);
    if (r < 0) return r;
    defer _ = c.sd_bus_message_unref(reply);
    r = c.sd_bus_message_append(reply, "u", @as(c_uint, response_error));
    if (r >= 0) r = c.sd_bus_message_open_container(reply, c.SD_BUS_TYPE_ARRAY, "{sv}");
    if (r >= 0) r = c.sd_bus_message_close_container(reply);
    if (r >= 0) r = c.sd_bus_send(null, reply, null);
    return if (r < 0) r else 1;
}

fn getVersion(
    bus: ?*c.sd_bus,
    path: [*c]const u8,
    interface: [*c]const u8,
    property: [*c]const u8,
    reply: ?*c.sd_bus_message,
    userdata: ?*anyopaque,
    ret_error: [*c]c.sd_bus_error,
) callconv(.c) c_int {
    _ = bus;
    _ = path;
    _ = interface;
    _ = property;
    _ = userdata;
    _ = ret_error;
    return c.sd_bus_message_append(reply, "u", @as(c_uint, 2));
}

fn makeVtable() [5]Vtable {
    var vt: [5]Vtable = std.mem.zeroes([5]Vtable);
    vt[0].type = 60; // _SD_BUS_VTABLE_START
    vt[0].x.start = .{
        .element_size = @sizeOf(Vtable),
        // _SD_BUS_VTABLE_PARAM_NAMES: verified against systemd's
        // bus-introspect.c (v257/v262) — a method with names = null goes
        // through strempty(NULL) and emits unnamed args; it never
        // dereferences null. Do not add methods with names without
        // also checking the linked systemd's vtable layout.
        .features = 1, // _SD_BUS_VTABLE_PARAM_NAMES
        .format_ref = &c.sd_bus_object_vtable_format,
    };
    vt[1].type = 77; // _SD_BUS_VTABLE_METHOD
    vt[1].x.method = .{
        .member = "Screenshot",
        .signature = "ossa{sv}",
        .result = "ua{sv}",
        .handler = methodScreenshot,
        .offset = 0,
        .names = null,
    };
    vt[2].type = 77; // _SD_BUS_VTABLE_METHOD
    vt[2].x.method = .{
        .member = "PickColor",
        .signature = "ossa{sv}",
        .result = "ua{sv}",
        .handler = methodPickColor,
        .offset = 0,
        .names = null,
    };
    vt[3].type = 80; // _SD_BUS_VTABLE_PROPERTY
    vt[3].flags[0] = 16; // SD_BUS_VTABLE_PROPERTY_CONST
    vt[3].x.property = .{
        .member = "version",
        .signature = "u",
        .get = getVersion,
        .set = null,
        .offset = 0,
    };
    vt[4].type = 62; // _SD_BUS_VTABLE_END
    return vt;
}

const usage =
    \\acwm-portal - screenshot portal backend for acwm
    \\
    \\  Runs a session-bus service (org.freedesktop.impl.portal.desktop.acwm)
    \\  implementing org.freedesktop.impl.portal.Screenshot. Intended to be
    \\  started via dbus activation; no command-line options.
    \\
    \\  Environment:
    \\    WAYLAND_DISPLAY           display to capture from
    \\    ACWM_PORTAL_OUTPUT        output name override
    \\    ACWM_INSTANCE_SIGNATURE   acwm IPC socket path (set by acwm)
    \\
;

pub fn main(init: std.process.Init) u8 {
    const args = init.minimal.args.vector;
    if (args.len > 1) {
        const first = std.mem.span(args[1]);
        if (std.mem.eql(u8, first, "-h") or std.mem.eql(u8, first, "--help")) {
            var buf: [1024]u8 = undefined;
            var w = std.Io.File.stdout().writer(init.io, &buf);
            w.interface.writeAll(usage) catch return 1;
            w.interface.flush() catch return 1;
            return 0;
        }
    }

    _ = c.umask(0o077);

    var bus: ?*c.sd_bus = null;
    var r = c.sd_bus_default_user(&bus);
    if (r < 0) {
        std.debug.print("acwm-portal: cannot connect to the user bus: {s}\n", .{std.mem.span(c.strerror(-r))});
        return 1;
    }
    var vt = makeVtable();
    r = c.sd_bus_add_object_vtable(bus, null, portal_object_path, screenshot_iface, @ptrCast(&vt), null);
    if (r < 0) {
        std.debug.print("acwm-portal: vtable registration failed: {s}\n", .{std.mem.span(c.strerror(-r))});
        return 1;
    }
    r = c.sd_bus_request_name(bus, portal_dbus_name, 0);
    if (r < 0) {
        std.debug.print("acwm-portal: failed to take bus name {s}: {s}\n", .{ portal_dbus_name, std.mem.span(c.strerror(-r)) });
        return 1;
    }

    while (true) {
        r = c.sd_bus_process(bus, null);
        if (r < 0) {
            std.debug.print("acwm-portal: sd_bus_process failed: {s}\n", .{std.mem.span(c.strerror(-r))});
            return 1;
        }
        if (r > 0) continue;
        r = c.sd_bus_wait(bus, std.math.maxInt(u64));
        if (r < 0) {
            std.debug.print("acwm-portal: sd_bus_wait failed: {s}\n", .{std.mem.span(c.strerror(-r))});
            return 1;
        }
    }
}
