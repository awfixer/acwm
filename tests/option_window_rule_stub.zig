const std = @import("std");
const cc_ = @import("cc");
const ffi_ = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const snprintf = cc_.snprintf;
const server = &cc_.server;
const config = &cc_.config;

const zeroes = std.mem.zeroes;
pub const StubKeySymCode = extern struct {
    keysym: u32 = 0,
    keycode: StubMultiKeycode = @import("std").mem.zeroes(StubMultiKeycode),
    type: i32 = 0,
    unresolved: bool = false,
};

pub const StubMultiKeycode = extern struct {
    keycode1: u32 = 0,
    keycode2: u32 = 0,
    keycode3: u32 = 0,
};

pub export var stub_last_error: [1024]u8 = [1]u8{
    0,
} ++ @as([1023]u8, @splat(0));

pub export var stub_error_count: c_int = 0;

pub export var stub_anim_type_return: i32 = 0;

pub export var stub_tag_mask_return: u32 = 0;

pub export var stub_tag_mask_input: [128]u8 = [1]u8{
    0,
} ++ @as([127]u8, @splat(0));

pub export var stub_mod_return: u32 = 0;

pub export var stub_mod_input: [128]u8 = [1]u8{
    0,
} ++ @as([127]u8, @splat(0));

pub export var stub_key_type: i32 = 1;

pub export var stub_key_keysym: u32 = 'a';

pub export var stub_key_input: [128]u8 = [1]u8{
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
    _ = &value;
    return stub_anim_type_return;
}

pub export fn parse_tag_mask(arg_str: [*c]u8) u32 {
    var str = arg_str;
    _ = &str;
    if (str != null) {
        _ = snprintf(@ptrCast(@alignCast(&stub_tag_mask_input)), @sizeOf(@TypeOf(stub_tag_mask_input)), "%s", str);
    }
    return stub_tag_mask_return;
}

pub export fn parse_mod(arg_mod_str: [*c]const u8) u32 {
    var mod_str = arg_mod_str;
    _ = &mod_str;
    if (mod_str != null) {
        _ = snprintf(@ptrCast(@alignCast(&stub_mod_input)), @sizeOf(@TypeOf(stub_mod_input)), "%s", mod_str);
    }
    return stub_mod_return;
}

pub export fn parse_key(arg_key_str: [*c]const u8, arg_isbindsym: bool) StubKeySymCode {
    var key_str = arg_key_str;
    _ = &key_str;
    var isbindsym = arg_isbindsym;
    _ = &isbindsym;
    _ = &isbindsym;
    if (key_str != null) {
        _ = snprintf(@ptrCast(@alignCast(&stub_key_input)), @sizeOf(@TypeOf(stub_key_input)), "%s", key_str);
    }
    var code: StubKeySymCode = StubKeySymCode{
        .keysym = 0,
        .keycode = @import("std").mem.zeroes(StubMultiKeycode),
        .type = 0,
        .unresolved = false,
    };
    _ = &code;
    code.type = stub_key_type;
    code.keysym = stub_key_keysym;
    return code;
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
