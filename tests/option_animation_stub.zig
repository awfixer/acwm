const std = @import("std");
const cc = @import("cc");
const ffi = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const snprintf = cc.snprintf;
const server = &cc.server;
const config = &cc.config;

pub export var stub_anim_type_return: i32 = 0;

pub export var stub_anim_type_value: [128]u8 = [1]u8{
    0,
} ++ @as([127]u8, @splat(0));

pub export var stub_double_array_return: i32 = 4;

pub export var stub_double_array_calls: c_int = 0;

pub export var stub_double_array_input: [128]u8 = [1]u8{
    0,
} ++ @as([127]u8, @splat(0));

pub export var stub_last_error: [512]u8 = [1]u8{
    0,
} ++ @as([511]u8, @splat(0));

pub export var stub_error_count: c_int = 0;

pub export fn animation_type_from_string(arg_value: [*c]const u8) i32 {
    var value = arg_value;
    _ = &value;
    if (value != null) {
        _ = snprintf(@ptrCast(@alignCast(&stub_anim_type_value)), @sizeOf(@TypeOf(stub_anim_type_value)), "%s", value);
    }
    return stub_anim_type_return;
}

pub export fn parse_double_array(arg_input: [*c]const u8, arg_output: [*c]f64, arg_max_count: i32) i32 {
    var input = arg_input;
    _ = &input;
    var output = arg_output;
    _ = &output;
    var max_count = arg_max_count;
    _ = &max_count;
    stub_double_array_calls += 1;
    if (input != null) {
        _ = snprintf(@ptrCast(@alignCast(&stub_double_array_input)), @sizeOf(@TypeOf(stub_double_array_input)), "%s", input);
    }
    const static_local_values = struct {
        const values: [4]f64 = [4]f64{
            0.1,
            0.2,
            0.3,
            0.4,
        };
    };
    _ = &static_local_values;
    var n: i32 = stub_double_array_return;
    _ = &n;
    if (n > max_count) {
        n = max_count;
    }
    {
        var i: i32 = 0;
        _ = &i;
        while (i < n) : (i += 1) {
            output[@bitCast(@as(isize, @intCast(i)))] = static_local_values.values[@bitCast(@as(isize, @intCast(i)))];
        }
    }
    return n;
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
