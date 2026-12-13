const std = @import("std");
const cc = @import("cc");
const ffi = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const Config = cc.Config;
const snprintf = cc.snprintf;
const strcmp = cc.strcmp;
const strdup = cc.strdup;
const server = &cc.server;
const config = &cc.config;

pub export var stub_apply_calls: c_int = 0;

pub export var stub_apply_keys: [64][256]u8 = @import("std").mem.zeroes([64][256]u8);

pub export var stub_apply_values: [64][4096]u8 = @import("std").mem.zeroes([64][4096]u8);

pub export var stub_apply_lines: [64]c_int = @import("std").mem.zeroes([64]c_int);

pub export var stub_parse_calls: c_int = 0;

pub export var stub_parse_names: [16][256]u8 = @import("std").mem.zeroes([16][256]u8);

pub export var stub_parse_pairs: [16][8192]u8 = @import("std").mem.zeroes([16][8192]u8);

pub export var stub_parse_lines: [16]c_int = @import("std").mem.zeroes([16]c_int);

pub export var stub_report_calls: c_int = 0;

pub export var stub_error_calls: c_int = 0;

pub export var stub_expand_calls: c_int = 0;

pub export var stub_expand_value: [256]u8 = @import("std").mem.zeroes([256]u8);

pub export var stub_fail_key: [256]u8 = @import("std").mem.zeroes([256]u8);

pub export var stub_fail_rule: c_int = 0;

pub export fn apply_option_expanded(arg_config_1: [*c]Config, arg_key: [*c]u8, arg_value: [*c]u8, arg_line_number: c_int) bool {
    var config_1 = arg_config_1;
    _ = &config_1;
    var key = arg_key;
    _ = &key;
    var value = arg_value;
    _ = &value;
    var line_number = arg_line_number;
    _ = &line_number;
    _ = &config_1;
    var i: c_int = stub_apply_calls;
    _ = &i;
    if (i < @as(c_int, 64)) {
        _ = snprintf(@ptrCast(@alignCast(&stub_apply_keys[@bitCast(@as(isize, @intCast(i)))])), @sizeOf(@TypeOf(stub_apply_keys[@bitCast(@as(isize, @intCast(i)))])), "%s", key);
        _ = snprintf(@ptrCast(@alignCast(&stub_apply_values[@bitCast(@as(isize, @intCast(i)))])), @sizeOf(@TypeOf(stub_apply_values[@bitCast(@as(isize, @intCast(i)))])), "%s", value);
        stub_apply_lines[@bitCast(@as(isize, @intCast(i)))] = line_number;
    }
    stub_apply_calls += 1;
    if ((@as(c_int, stub_fail_key[@as(c_int, 0)]) != 0) and (strcmp(@ptrCast(@alignCast(&stub_fail_key)), key) == @as(c_int, 0))) return false;
    return true;
}

pub export fn parse_option(arg_config_1: [*c]Config, arg_key: [*c]u8, arg_value: [*c]u8, arg_line_number: c_int) bool {
    var config_1 = arg_config_1;
    _ = &config_1;
    var key = arg_key;
    _ = &key;
    var value = arg_value;
    _ = &value;
    var line_number = arg_line_number;
    _ = &line_number;
    _ = &config_1;
    var i: c_int = stub_parse_calls;
    _ = &i;
    if (i < @as(c_int, 16)) {
        _ = snprintf(@ptrCast(@alignCast(&stub_parse_names[@bitCast(@as(isize, @intCast(i)))])), @sizeOf(@TypeOf(stub_parse_names[@bitCast(@as(isize, @intCast(i)))])), "%s", key);
        _ = snprintf(@ptrCast(@alignCast(&stub_parse_pairs[@bitCast(@as(isize, @intCast(i)))])), @sizeOf(@TypeOf(stub_parse_pairs[@bitCast(@as(isize, @intCast(i)))])), "%s", value);
        stub_parse_lines[@bitCast(@as(isize, @intCast(i)))] = line_number;
    }
    stub_parse_calls += 1;
    return stub_fail_rule == @as(c_int, 0);
}

pub export fn expand_config_variables(arg_value: [*c]const u8) [*c]u8 {
    var value = arg_value;
    _ = &value;
    _ = &value;
    stub_expand_calls += 1;
    if (@as(c_int, stub_expand_value[@as(c_int, 0)]) != 0) return strdup(@ptrCast(@alignCast(&stub_expand_value)));
    return null;
}

pub export fn report_config_line_error(arg_full_path: [*c]const u8, arg_line_number: c_int, arg_line: [*c]const u8) void {
    var full_path = arg_full_path;
    _ = &full_path;
    var line_number = arg_line_number;
    _ = &line_number;
    var line = arg_line;
    _ = &line;
    _ = &full_path;
    _ = &line_number;
    _ = &line;
    stub_report_calls += 1;
}

export fn stub_acwm_error_impl(log: bool, verbosity: c_uint, file: [*c]const u8, line: c_int, fmt: [*c]const u8, message: [*c]const u8) callconv(.c) void {
    _ = log;
    _ = verbosity;
    _ = file;
    _ = line;
    _ = fmt;
    stub_error_calls += 1;
    _ = message;
}
