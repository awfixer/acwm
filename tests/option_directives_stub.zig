const std = @import("std");
const cc = @import("cc");
const ffi = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const snprintf = cc.snprintf;
const server = &cc.server;

pub export var stub_last_error: [1024]u8 = [1]u8{
    0,
} ++ @as([1023]u8, @splat(0));

pub export var stub_error_count: c_int = 0;

pub export var stub_var_name_valid: bool = true;

pub export var stub_var_name: [128]u8 = [1]u8{
    0,
} ++ @as([127]u8, @splat(0));

pub export var stub_var_value: [128]u8 = [1]u8{
    0,
} ++ @as([127]u8, @splat(0));

pub export var stub_var_calls: c_int = 0;

pub export var stub_config_path: [256]u8 = [1]u8{
    0,
} ++ @as([255]u8, @splat(0));

pub export var stub_config_must_exist: c_int = -@as(c_int, 1);

pub export var stub_config_calls: c_int = 0;

pub fn is_space(arg_ch: u8) callconv(.c) c_int {
    var ch = arg_ch;
    _ = &ch;
    return @intFromBool((((@as(c_int, ch) == @as(c_int, ' ')) or (@as(c_int, ch) == @as(c_int, '\t'))) or (@as(c_int, ch) == @as(c_int, '\n'))) or (@as(c_int, ch) == @as(c_int, '\r')));
}

pub export fn trim_whitespace(arg_str: [*c]u8) void {
    var str = arg_str;
    _ = &str;
    if (!(str != null)) return;
    var start: [*c]u8 = str;
    _ = &start;
    while ((@as(c_int, start.*) != 0) and (is_space(start.*) != 0)) {
        start += 1;
    }
    if (start != str) {
        var d: [*c]u8 = str;
        _ = &d;
        while (@as(c_int, start.*) != 0) {
            (blk: {
                const ref = &d;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            }).* = (blk: {
                const ref = &start;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            }).*;
        }
        d.* = '\x00';
    }
    var end: [*c]u8 = str;
    _ = &end;
    while (@as(c_int, end.*) != 0) {
        end += 1;
    }
    while ((end > str) and (is_space(end[@bitCast(@as(isize, @intCast(-@as(c_int, 1))))]) != 0)) {
        end -= 1;
    }
    end.* = '\x00';
}

pub export fn is_valid_var_name(arg_name: [*c]const u8) bool {
    var name = arg_name;
    _ = &name;
    _ = &name;
    return stub_var_name_valid;
}

pub export fn set_config_var(arg_name: [*c]const u8, arg_value: [*c]const u8) void {
    var name = arg_name;
    _ = &name;
    var value = arg_value;
    _ = &value;
    stub_var_calls += 1;
    if (name != null) {
        _ = snprintf(@ptrCast(@alignCast(&stub_var_name)), @sizeOf(@TypeOf(stub_var_name)), "%s", name);
    }
    if (value != null) {
        _ = snprintf(@ptrCast(@alignCast(&stub_var_value)), @sizeOf(@TypeOf(stub_var_value)), "%s", value);
    }
}

pub export fn parse_config_file(arg_config: ?*anyopaque, arg_file_path: [*c]const u8, arg_must_exist: bool) bool {
    var config = arg_config;
    _ = &config;
    var file_path = arg_file_path;
    _ = &file_path;
    var must_exist = arg_must_exist;
    _ = &must_exist;
    _ = &config;
    stub_config_calls += 1;
    stub_config_must_exist = if (must_exist) @as(c_int, 1) else @as(c_int, 0);
    if (file_path != null) {
        _ = snprintf(@ptrCast(@alignCast(&stub_config_path)), @sizeOf(@TypeOf(stub_config_path)), "%s", file_path);
    }
    return true;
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
