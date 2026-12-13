//! Native Zig port of common/log.c.
//!
//! The C-variadic entry points live in log_va.c so this file has no
//! @cVaStart: LLVM refuses the aarch64 VaList type, and the self-hosted
//! backend miscompiles control flow there. The C wrapper formats the message
//! and calls the non-variadic exports below.

const std = @import("std");
const c = @import("cc");

extern "c" fn write(fd: c_int, buf: [*]const u8, count: usize) isize;

/// Writes to stderr without std.fmt, matching the unbuffered C log port.
fn writeStderr(text: []const u8) void {
    var off: usize = 0;
    while (off < text.len) {
        const n = write(2, text.ptr + off, text.len - off);
        if (n <= 0) return;
        off += @intCast(n);
    }
}

const tag_error_color = "\x1b[1m\x1b[31m[ERROR]:\x1b[0m ";
const tag_info_color = "\x1b[1m\x1b[33m[WARN]:\x1b[0m ";
const tag_debug_color = "\x1b[1;32m[DEBUG]:\x1b[0m ";
const tag_error_plain = "[ERROR]: ";
const tag_info_plain = "[WARN]: ";
const tag_debug_plain = "[DEBUG]: ";

fn colorTag(verbosity: c.enum_wlr_log_importance) []const u8 {
    return switch (verbosity) {
        c.WLR_ERROR => tag_error_color,
        c.WLR_INFO => tag_info_color,
        c.WLR_DEBUG => tag_debug_color,
        else => "",
    };
}

fn plainTag(verbosity: c.enum_wlr_log_importance) []const u8 {
    return switch (verbosity) {
        c.WLR_ERROR => tag_error_plain,
        c.WLR_INFO => tag_info_plain,
        c.WLR_DEBUG => tag_debug_plain,
        else => "",
    };
}

fn isPrintable(verbosity: c.enum_wlr_log_importance) bool {
    return verbosity == c.WLR_ERROR or verbosity == c.WLR_INFO or verbosity == c.WLR_DEBUG;
}

fn emit(
    log: bool,
    tagged: bool,
    verbosity: c.enum_wlr_log_importance,
    file: [*:0]const u8,
    line: c_int,
    message: [*:0]const u8,
) void {
    const text = std.mem.span(message);

    if (log) {
        var full: [4096 + 32]u8 = undefined;
        const prefixed = std.mem.printSentinel(
            &full,
            "[{s}:{d}] {s}",
            .{ std.mem.span(file), line, text },
            0,
        ) catch {
            c._wlr_log(verbosity, "%s", message);
            return;
        };
        c._wlr_log(verbosity, "%s", prefixed.ptr);
        return;
    }

    if (isPrintable(verbosity)) {
        if (tagged) writeStderr(colorTag(verbosity));
        writeStderr(text);
    }

    if (c.config_error_store_active()) {
        var full: [4096 + 32]u8 = undefined;
        const tagged_text = std.mem.printSentinel(
            &full,
            "{s}{s}",
            .{ if (tagged) plainTag(verbosity) else "", text },
            0,
        ) catch {
            c.config_error_store_record(message);
            return;
        };
        c.config_error_store_record(tagged_text.ptr);
    }
}

export fn acwm_log_init(
    verbosity: c.enum_wlr_log_importance,
    callback: c.wlr_log_func_t,
) callconv(.c) void {
    c.wlr_log_init(verbosity, callback);
}

export fn acwm_error_impl_msg(log: bool, verbosity: c.enum_wlr_log_importance, file: [*:0]const u8, line: c_int, message: [*:0]const u8) callconv(.c) void {
    emit(log, true, verbosity, file, line, message);
}

export fn acwm_error_untagged_msg(verbosity: c.enum_wlr_log_importance, message: [*:0]const u8) callconv(.c) void {
    emit(false, false, verbosity, "", 0, message);
}
