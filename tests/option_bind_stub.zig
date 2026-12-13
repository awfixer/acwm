const std = @import("std");
const cc = @import("cc");
const ffi = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const Arg = cc.Arg;
const Config = cc.Config;
const FuncType = cc.FuncType;
const KEY_TYPE_SYM = cc.KEY_TYPE_SYM;
const KeyBinding = cc.KeyBinding;
const KeySymCode = cc.KeySymCode;
const MultiKeycode = cc.MultiKeycode;
const snprintf = cc.snprintf;
const strcmp = cc.strcmp;
const strcpy = ffi.strcpy;
const server = &cc.server;
const config = &cc.config;

pub export var stub_last_error: [1024]u8 = [1]u8{
    0,
} ++ @as([1023]u8, @splat(0));

pub export var stub_error_count: c_int = 0;

pub export var stub_bind_calls: c_int = 0;

pub export var stub_bind_key: [64]u8 = [1]u8{
    0,
} ++ @as([63]u8, @splat(0));

pub export var stub_bind_sym: c_int = 0;

pub export var stub_mod_return: u32 = 64;

pub export var stub_button_return: u32 = 272;

pub export var stub_direction_return: i32 = 0;

pub export var stub_fold_return: i32 = 1;

pub export var stub_key_type: i32 = 1;

pub export var stub_key_keysym: u32 = 'q';

pub export var stub_key_bindsym: c_int = -@as(c_int, 1);

pub export var stub_key_input: [64]u8 = [1]u8{
    0,
} ++ @as([63]u8, @splat(0));

pub export var stub_func_null: c_int = 0;

pub export var stub_func_calls: c_int = 0;

pub export var stub_func_name: [128]u8 = [1]u8{
    0,
} ++ @as([127]u8, @splat(0));

pub export var stub_arg1: [128]u8 = [1]u8{
    0,
} ++ @as([127]u8, @splat(0));

pub export var stub_arg2: [128]u8 = [1]u8{
    0,
} ++ @as([127]u8, @splat(0));

pub export var stub_file_index: c_int = -@as(c_int, 1);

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

pub export fn parse_bind_flags(arg_str: [*c]const u8, arg_kb: [*c]KeyBinding) void {
    var str = arg_str;
    _ = &str;
    var kb = arg_kb;
    _ = &kb;
    stub_bind_calls += 1;
    if (str != null) {
        _ = snprintf(@ptrCast(@alignCast(&stub_bind_key)), @sizeOf(@TypeOf(stub_bind_key)), "%s", str);
    }
    if (stub_bind_sym != 0) {
        kb.*.keysymcode.type = KEY_TYPE_SYM;
    }
}

pub export fn set_binding_keymode(arg_config_1: [*c]Config, arg_mode: [*c]u8, arg_iscommonmode: [*c]bool, arg_isdefaultmode: [*c]bool) void {
    var config_1 = arg_config_1;
    _ = &config_1;
    var mode = arg_mode;
    _ = &mode;
    var iscommonmode = arg_iscommonmode;
    _ = &iscommonmode;
    var isdefaultmode = arg_isdefaultmode;
    _ = &isdefaultmode;
    _ = strcpy(mode, @ptrCast(@alignCast(&config_1.*.keymode)));
    if (strcmp(mode, "common") == @as(c_int, 0)) {
        iscommonmode.* = true;
        isdefaultmode.* = false;
    } else if (strcmp(mode, "default") == @as(c_int, 0)) {
        isdefaultmode.* = true;
        iscommonmode.* = false;
    } else {
        isdefaultmode.* = false;
        iscommonmode.* = false;
    }
}

pub export fn parse_mod(arg_mod_str: [*c]const u8) u32 {
    var mod_str = arg_mod_str;
    _ = &mod_str;
    _ = &mod_str;
    return stub_mod_return;
}

pub export fn parse_button(arg_str: [*c]const u8) u32 {
    var str = arg_str;
    _ = &str;
    _ = &str;
    return stub_button_return;
}

pub export fn parse_direction(arg_str: [*c]const u8) i32 {
    var str = arg_str;
    _ = &str;
    _ = &str;
    return stub_direction_return;
}

pub export fn parse_fold_state(arg_str: [*c]const u8) i32 {
    var str = arg_str;
    _ = &str;
    _ = &str;
    return stub_fold_return;
}

pub export fn parse_key(arg_key_str: [*c]const u8, arg_isbindsym: bool) KeySymCode {
    var key_str = arg_key_str;
    _ = &key_str;
    var isbindsym = arg_isbindsym;
    _ = &isbindsym;
    if (key_str != null) {
        _ = snprintf(@ptrCast(@alignCast(&stub_key_input)), @sizeOf(@TypeOf(stub_key_input)), "%s", key_str);
    }
    stub_key_bindsym = if (isbindsym) @as(c_int, 1) else @as(c_int, 0);
    var code: KeySymCode = KeySymCode{
        .keysym = 0,
        .keycode = @import("std").mem.zeroes(MultiKeycode),
        .type = 0,
        .unresolved = false,
    };
    _ = &code;
    code.type = stub_key_type;
    code.keysym = stub_key_keysym;
    return code;
}

pub fn dummy_func(arg_arg: [*c]const Arg) callconv(.c) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn parse_func_name(arg_func_name: [*c]u8, arg_arg: [*c]Arg, arg_arg_value: [*c]u8, arg_arg_value2: [*c]u8, arg_arg_value3: [*c]u8, arg_arg_value4: [*c]u8, arg_arg_value5: [*c]u8) FuncType {
    var func_name = arg_func_name;
    _ = &func_name;
    var arg = arg_arg;
    _ = &arg;
    var arg_value = arg_arg_value;
    _ = &arg_value;
    var arg_value2 = arg_arg_value2;
    _ = &arg_value2;
    var arg_value3 = arg_arg_value3;
    _ = &arg_value3;
    var arg_value4 = arg_arg_value4;
    _ = &arg_value4;
    var arg_value5 = arg_arg_value5;
    _ = &arg_value5;
    _ = &arg_value3;
    _ = &arg_value4;
    _ = &arg_value5;
    _ = &arg;
    stub_func_calls += 1;
    if (func_name != null) {
        _ = snprintf(@ptrCast(@alignCast(&stub_func_name)), @sizeOf(@TypeOf(stub_func_name)), "%s", func_name);
    }
    if (arg_value != null) {
        _ = snprintf(@ptrCast(@alignCast(&stub_arg1)), @sizeOf(@TypeOf(stub_arg1)), "%s", arg_value);
    }
    if (arg_value2 != null) {
        _ = snprintf(@ptrCast(@alignCast(&stub_arg2)), @sizeOf(@TypeOf(stub_arg2)), "%s", arg_value2);
    }
    if (stub_func_null != 0) return null;
    return dummy_func;
}

pub export fn config_current_file_index() c_int {
    return stub_file_index;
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
