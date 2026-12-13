const std = @import("std");
const cc = @import("cc");
const ffi = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const snprintf = cc.snprintf;
const server = &cc.server;
const config = &cc.config;

pub export var stub_last_error: [1024]u8 = [1]u8{
    0,
} ++ @as([1023]u8, @splat(0));

pub export var stub_error_count: c_int = 0;

pub export var stub_anim_type_return: i32 = 0;

pub export var stub_anim_type_value: [128]u8 = [1]u8{
    0,
} ++ @as([127]u8, @splat(0));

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

pub export fn animation_type_from_string(arg_value: [*c]const u8) i32 {
    var value = arg_value;
    _ = &value;
    if (value != null) {
        _ = snprintf(@ptrCast(@alignCast(&stub_anim_type_value)), @sizeOf(@TypeOf(stub_anim_type_value)), "%s", value);
    }
    return stub_anim_type_return;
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
