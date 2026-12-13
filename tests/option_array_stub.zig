const std = @import("std");
const cc = @import("cc");
const ffi = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const server = &cc.server;
const config = &cc.config;

pub export var stub_last_error: [1024]u8 = [1]u8{
    0,
} ++ @as([1023]u8, @splat(0));

pub export var stub_error_count: c_int = 0;

pub export var stub_sanitize_calls: c_int = 0;

pub export fn sanitize_string(arg_str: [*c]u8) [*c]u8 {
    var str = arg_str;
    _ = &str;
    stub_sanitize_calls += 1;
    if (!(str != null)) return str;
    while (@as(c_int, str.*) == @as(c_int, ' ')) {
        str += 1;
    }
    var end: [*c]u8 = str;
    _ = &end;
    while (@as(c_int, end.*) != 0) {
        end += 1;
    }
    while ((end > str) and (@as(c_int, end[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))]) == @as(c_int, ' '))) {
        end -= 1;
    }
    end.* = '\x00';
    return str;
}

export fn stub_acwm_error_impl(log: bool, verbosity: c_uint, file: [*c]const u8, line: c_int, fmt: [*c]const u8, message: [*c]const u8) callconv(.c) void {
    _ = log;
    _ = verbosity;
    _ = file;
    _ = line;
    _ = fmt;
    const msg = std.mem.span(message);
    const n = @min(msg.len, stub_last_error.len - 1);
    @memcpy(stub_last_error[0..n], msg[0..n]);
    stub_last_error[n] = 0;
    stub_error_count += 1;
}

export fn stub_acwm_error_untagged(verbosity: c_uint, fmt: [*c]const u8, message: [*c]const u8) callconv(.c) void {
    _ = verbosity;
    _ = fmt;
    _ = message;
}
