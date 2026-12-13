const std = @import("std");
const cc = @import("cc");
const ffi = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const server = &cc.server;
const config = &cc.config;

pub export var stub_last_error: [1024]u8 = @import("std").mem.zeroes([1024]u8);

pub export var stub_error_count: c_int = 0;

pub export var stub_file_paths: [4][*c]const u8 = [1][*c]const u8{
    null,
} ++ @as([3][*c]const u8, @splat(null));

pub export var stub_file_paths_count: c_int = 0;

pub export fn config_file_path_at(arg_index: c_int) [*c]const u8 {
    var index = arg_index;
    _ = &index;
    if ((index < @as(c_int, 0)) or (index >= stub_file_paths_count)) return null;
    return stub_file_paths[@bitCast(@as(isize, @intCast(index)))];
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
