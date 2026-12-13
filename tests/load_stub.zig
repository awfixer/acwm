const std = @import("std");
const cc = @import("cc");
const ffi = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const Arg = cc.Arg;
const Config = cc.Config;
const FILE = cc.FILE;
const KeyMode = cc.KeyMode;
const MultiKeycode = cc.MultiKeycode;
const enum_xkb_keymap_compile_flags = ffi.enum_xkb_keymap_compile_flags;
const memmove = ffi.memmove;
const snprintf = cc.snprintf;
const strlen = cc.strlen;
const struct_AcwmServer = cc.struct_AcwmServer;
const struct_wl_list = cc.struct_wl_list;
const struct_wl_listener = cc.struct_wl_listener;
const struct_wl_signal = cc.struct_wl_signal;
const struct_wlr_box = cc.struct_wlr_box;
const struct_wlr_scene_tree = cc.struct_wlr_scene_tree;
const struct_xkb_context = cc.struct_xkb_context;
const struct_xkb_keymap = cc.struct_xkb_keymap;
const struct_xkb_rule_names = cc.struct_xkb_rule_names;
const xkb_keysym_t = cc.xkb_keysym_t;
const config = &cc.config;

pub export var server: struct_AcwmServer = struct_AcwmServer{
    .display = null,
    .event_loop = null,
    .backend = null,
    .headless_backend = null,
    .pending_headless_output_name = null,
    .scene = null,
    .layers = @import("std").mem.zeroes([20][*c]struct_wlr_scene_tree),
    .layers_wrap = @import("std").mem.zeroes([20][*c]struct_wlr_scene_tree),
    .renderer = null,
    .allocator = null,
    .compositor = null,
    .xdg_shell = null,
    .decoration_manager = null,
    .clients = @import("std").mem.zeroes(struct_wl_list),
    .focus_stack = @import("std").mem.zeroes(struct_wl_list),
    .fadeout_clients = @import("std").mem.zeroes(struct_wl_list),
    .fadeout_layers = @import("std").mem.zeroes(struct_wl_list),
    .idle_notifier = null,
    .idle_inhibit_manager = null,
    .layer_shell = null,
    .output_manager = null,
    .virtual_keyboard_manager = null,
    .keyboard_shortcuts_inhibit = null,
    .virtual_pointer_manager = null,
    .power_manager = null,
    .ext_image_copy_capture_manager = null,
    .pointer_gestures = null,
    .drm_lease_manager = null,
    .print_status_manager = null,
    .cursor = null,
    .cursor_manager = null,
    .session = null,
    .root_bg = null,
    .session_lock_manager = null,
    .locked_bg = null,
    .current_lock = null,
    .drag_icon = null,
    .cursor_shape_manager = null,
    .pointer_constraints = null,
    .relative_pointer_manager = null,
    .active_constraint = null,
    .foreign_toplevel_manager = null,
    .tearing_control = null,
    .tearing_new_object_listener = @import("std").mem.zeroes(struct_wl_listener),
    .input_method_manager = null,
    .text_input_manager = null,
    .input_method_relay = null,
    .ext_workspace_manager = null,
    .ext_workspace_commit_listener = @import("std").mem.zeroes(struct_wl_listener),
    .seat = null,
    .keyboard_group = null,
    .last_active_keyboard = null,
    .input_devices = @import("std").mem.zeroes(struct_wl_list),
    .seat_devices = @import("std").mem.zeroes(struct_wl_list),
    .standalone_keyboards = @import("std").mem.zeroes(struct_wl_list),
    .virtual_keyboards = @import("std").mem.zeroes(struct_wl_list),
    .keyboard_shortcut_inhibitors = @import("std").mem.zeroes(struct_wl_list),
    .cursor_mode = 0,
    .tablet_manager = null,
    .tablets = @import("std").mem.zeroes(struct_wl_list),
    .tablet_pads = @import("std").mem.zeroes(struct_wl_list),
    .tablet_tool_axis_listener = @import("std").mem.zeroes(struct_wl_listener),
    .tablet_tool_button_listener = @import("std").mem.zeroes(struct_wl_listener),
    .tablet_tool_proximity_listener = @import("std").mem.zeroes(struct_wl_listener),
    .tablet_tool_tip_listener = @import("std").mem.zeroes(struct_wl_listener),
    .touch_points = @import("std").mem.zeroes(struct_wl_list),
    .cursor_touch_down_listener = @import("std").mem.zeroes(struct_wl_listener),
    .cursor_touch_up_listener = @import("std").mem.zeroes(struct_wl_listener),
    .cursor_touch_cancel_listener = @import("std").mem.zeroes(struct_wl_listener),
    .cursor_touch_motion_listener = @import("std").mem.zeroes(struct_wl_listener),
    .cursor_touch_frame_listener = @import("std").mem.zeroes(struct_wl_listener),
    .grab_client = null,
    .drop_client = null,
    .resize_edge = 0,
    .hover_resize_edge = 0,
    .hover_resize_floating = false,
    .grab_is_border_resize = false,
    .grab_offset_x = 0,
    .grab_offset_y = 0,
    .grab_pointer_x = 0,
    .grab_pointer_y = 0,
    .drag_begin_cursor_x = 0,
    .drag_begin_cursor_y = 0,
    .start_drag_window = false,
    .last_apply_drag_time = 0,
    .group_bar_drag_pending = false,
    .group_bar_drag_client = null,
    .group_bar_drag_x = 0,
    .group_bar_drag_y = 0,
    .group_bar_hover = null,
    .drop_to_group = false,
    .output_layout = null,
    .scene_geometry = @import("std").mem.zeroes(struct_wlr_box),
    .monitors = @import("std").mem.zeroes(struct_wl_list),
    .selected_monitor = null,
    .scene_layout = null,
    .enable_gaps = 0,
    .axis_apply_time = 0,
    .axis_apply_dir = 0,
    .scroller_focus_lock = 0,
    .gesture_drive_mon = null,
    .gesture_drive_active = false,
    .swipe_fingers = 0,
    .swipe_dx = 0,
    .swipe_dy = 0,
    .render_border = false,
    .chvt_backup_tag = 0,
    .allow_frame_scheduling = false,
    .chvt_backup_monitor_name = @import("std").mem.zeroes([32]u8),
    .cursor_hidden = false,
    .tag_combo = false,
    .cli_config_path = @import("std").mem.zeroes([1024]u8),
    .active_capture_count = 0,
    .cli_debug_log = false,
    .last_hold_keycode = 0,
    .tagmask = 0,
    .next_client_id = 0,
    .session_locked = 0,
    .locked_modifiers = 0,
    .exclusive_focus = null,
    .child_pid = 0,
    .baked_points_move = null,
    .baked_points_open = null,
    .baked_points_tag = null,
    .baked_points_close = null,
    .baked_points_focus = null,
    .baked_points_opafadein = null,
    .baked_points_opafadeout = null,
    .hide_cursor_source = null,
    .keep_idle_inhibit_source = null,
    .idle_check_source = null,
    .last_activity_ms = 0,
    .idle_triggered = false,
    .idle_inhibited = false,
    .key_mode = @import("std").mem.zeroes(KeyMode),
    .print_status_signal = @import("std").mem.zeroes(struct_wl_signal),
    .print_status_listener = @import("std").mem.zeroes(struct_wl_listener),
    .cursor_axis_listener = @import("std").mem.zeroes(struct_wl_listener),
    .cursor_button_listener = @import("std").mem.zeroes(struct_wl_listener),
    .cursor_frame_listener = @import("std").mem.zeroes(struct_wl_listener),
    .cursor_motion_listener = @import("std").mem.zeroes(struct_wl_listener),
    .cursor_motion_absolute_listener = @import("std").mem.zeroes(struct_wl_listener),
    .gpu_reset_listener = @import("std").mem.zeroes(struct_wl_listener),
    .recreate_renderer_source = null,
    .layout_change_listener = @import("std").mem.zeroes(struct_wl_listener),
    .new_idle_inhibitor_listener = @import("std").mem.zeroes(struct_wl_listener),
    .new_input_device_listener = @import("std").mem.zeroes(struct_wl_listener),
    .new_virtual_keyboard_listener = @import("std").mem.zeroes(struct_wl_listener),
    .new_virtual_pointer_listener = @import("std").mem.zeroes(struct_wl_listener),
    .new_pointer_constraint_listener = @import("std").mem.zeroes(struct_wl_listener),
    .new_output_listener = @import("std").mem.zeroes(struct_wl_listener),
    .new_xdg_toplevel_listener = @import("std").mem.zeroes(struct_wl_listener),
    .new_xdg_popup_listener = @import("std").mem.zeroes(struct_wl_listener),
    .new_xdg_decoration_listener = @import("std").mem.zeroes(struct_wl_listener),
    .new_layer_surface_listener = @import("std").mem.zeroes(struct_wl_listener),
    .output_manager_apply_listener = @import("std").mem.zeroes(struct_wl_listener),
    .output_manager_test_listener = @import("std").mem.zeroes(struct_wl_listener),
    .output_power_manager_set_mode_listener = @import("std").mem.zeroes(struct_wl_listener),
    .ext_image_copy_capture_manager_new_session_listener = @import("std").mem.zeroes(struct_wl_listener),
    .request_cursor_listener = @import("std").mem.zeroes(struct_wl_listener),
    .request_set_psel_listener = @import("std").mem.zeroes(struct_wl_listener),
    .request_set_sel_listener = @import("std").mem.zeroes(struct_wl_listener),
    .request_set_cursor_shape_listener = @import("std").mem.zeroes(struct_wl_listener),
    .request_start_drag_listener = @import("std").mem.zeroes(struct_wl_listener),
    .start_drag_listener = @import("std").mem.zeroes(struct_wl_listener),
    .new_session_lock_listener = @import("std").mem.zeroes(struct_wl_listener),
    .drm_lease_request_listener = @import("std").mem.zeroes(struct_wl_listener),
    .keyboard_shortcuts_inhibit_new_inhibitor_listener = @import("std").mem.zeroes(struct_wl_listener),
    .last_cursor_surface_destroy_listener = @import("std").mem.zeroes(struct_wl_listener),
    .ext_foreign_toplevel_image_capture_source_manager = null,
    .new_foreign_toplevel_capture_listener = @import("std").mem.zeroes(struct_wl_listener),
    .foreign_toplevel_list = null,
    .xwayland = null,
    .sync_keymap = null,
    .new_xwayland_surface_listener = @import("std").mem.zeroes(struct_wl_listener),
    .xwayland_ready_listener = @import("std").mem.zeroes(struct_wl_listener),
};

pub export const xkb_fallback_rules: struct_xkb_rule_names = struct_xkb_rule_names{
    .rules = null,
    .model = null,
    .layout = null,
    .variant = null,
    .options = null,
};

pub export var stub_last_error: [1024]u8 = [1]u8{
    0,
} ++ @as([1023]u8, @splat(0));

pub export var stub_error_count: c_int = 0;

pub export var stub_free_config_calls: c_int = 0;

pub export var stub_set_default_calls: c_int = 0;

pub export var stub_override_calls: c_int = 0;

pub export var stub_create_keymap_calls: c_int = 0;

pub export var stub_store_begin_calls: c_int = 0;

pub export var stub_store_end_calls: c_int = 0;

pub export var stub_nag_update_calls: c_int = 0;

pub export var stub_conflict_calls: c_int = 0;

pub export var stub_conflict_result: c_int = 0;

pub export var stub_toml_calls: c_int = 0;

pub export var stub_toml_result: c_int = 1;

pub export var stub_apply_key: [128]u8 = [1]u8{
    0,
} ++ @as([127]u8, @splat(0));

pub export var stub_apply_value: [256]u8 = [1]u8{
    0,
} ++ @as([255]u8, @splat(0));

pub export var stub_apply_calls: c_int = 0;

pub export var stub_apply_result: c_int = 1;

pub export var stub_report_path: [256]u8 = [1]u8{
    0,
} ++ @as([255]u8, @splat(0));

pub export var stub_report_line: c_int = 0;

pub export var stub_report_text: [256]u8 = [1]u8{
    0,
} ++ @as([255]u8, @splat(0));

pub export var stub_report_calls: c_int = 0;

pub export var stub_find_count: c_int = 0;

pub export var stub_find_keycode: u32 = 7;

pub export var stub_keymap_new: ?*struct_xkb_keymap = @ptrFromInt(@as(usize, @intCast(@as(c_int, 1))));

pub export var stub_keymap_unref_calls: c_int = 0;

pub export var stub_keysym_name: [64]u8 = "key"[0..3].* ++ @as([61]u8, @splat(0));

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

pub export fn strip_quotes(arg_str: [*c]u8) void {
    var str = arg_str;
    _ = &str;
    if (!(str != null)) return;
    var len: usize = strlen(str);
    _ = &len;
    if (((len >= @as(usize, 2)) and ((@as(c_int, str[@as(c_int, 0)]) == @as(c_int, '"')) or (@as(c_int, str[@as(c_int, 0)]) == @as(c_int, '\'')))) and (@as(c_int, str[len -% @as(usize, 1)]) == @as(c_int, str[@as(c_int, 0)]))) {
        _ = memmove(@ptrCast(@alignCast(str)), @ptrCast(@alignCast(str + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))))), len -% @as(usize, 2));
        str[len -% @as(usize, 2)] = '\x00';
    }
}

pub export fn remove_comment(arg_str: [*c]u8) void {
    var str = arg_str;
    _ = &str;
    if (!(str != null)) return;
    var p: [*c]u8 = str;
    _ = &p;
    while (@as(c_int, p.*) != 0) {
        if (@as(c_int, p.*) == @as(c_int, '#')) {
            p.* = '\x00';
            return;
        }
        p += 1;
    }
}

pub export fn report_config_line_error(arg_full_path: [*c]const u8, arg_line_number: c_int, arg_line: [*c]const u8) void {
    var full_path = arg_full_path;
    _ = &full_path;
    var line_number = arg_line_number;
    _ = &line_number;
    var line = arg_line;
    _ = &line;
    stub_report_calls += 1;
    if (full_path != null) {
        _ = snprintf(@ptrCast(@alignCast(&stub_report_path)), @sizeOf(@TypeOf(stub_report_path)), "%s", full_path);
    }
    stub_report_line = line_number;
    if (line != null) {
        _ = snprintf(@ptrCast(@alignCast(&stub_report_text)), @sizeOf(@TypeOf(stub_report_text)), "%s", line);
    }
}

pub export fn apply_option_expanded(arg_config_1: ?*anyopaque, arg_key: [*c]u8, arg_value: [*c]u8, arg_line_number: c_int) bool {
    var config_1 = arg_config_1;
    _ = &config_1;
    var key = arg_key;
    _ = &key;
    var value = arg_value;
    _ = &value;
    var line_number = arg_line_number;
    _ = &line_number;
    _ = &config_1;
    _ = &line_number;
    stub_apply_calls += 1;
    if (key != null) {
        _ = snprintf(@ptrCast(@alignCast(&stub_apply_key)), @sizeOf(@TypeOf(stub_apply_key)), "%s", key);
    }
    if (value != null) {
        _ = snprintf(@ptrCast(@alignCast(&stub_apply_value)), @sizeOf(@TypeOf(stub_apply_value)), "%s", value);
    }
    return stub_apply_result != @as(c_int, 0);
}

pub export fn free_config() void {
    stub_free_config_calls += 1;
}

pub export fn set_value_default() void {
    stub_set_default_calls += 1;
}

pub export fn override_config() void {
    stub_override_calls += 1;
}

pub export fn create_config_keymap() void {
    stub_create_keymap_calls += 1;
}

pub export fn find_keycodes_for_keysym(arg_keymap: ?*struct_xkb_keymap, arg_sym: xkb_keysym_t, arg_multi_kc: [*c]MultiKeycode) i32 {
    var keymap = arg_keymap;
    _ = &keymap;
    var sym = arg_sym;
    _ = &sym;
    var multi_kc = arg_multi_kc;
    _ = &multi_kc;
    _ = &keymap;
    _ = &sym;
    if (stub_find_count > @as(c_int, 0)) {
        multi_kc.*.keycode1 = stub_find_keycode;
        multi_kc.*.keycode2 = 0;
        multi_kc.*.keycode3 = 0;
    }
    return stub_find_count;
}

pub export fn parse_toml_stream(arg_config_1: ?*anyopaque, arg_file: ?*FILE, arg_full_path: [*c]const u8) bool {
    var config_1 = arg_config_1;
    _ = &config_1;
    var file = arg_file;
    _ = &file;
    var full_path = arg_full_path;
    _ = &full_path;
    _ = &config_1;
    _ = &file;
    _ = &full_path;
    stub_toml_calls += 1;
    return stub_toml_result != @as(c_int, 0);
}

pub export fn check_key_binding_conflicts(arg_config_1: [*c]Config) bool {
    var config_1 = arg_config_1;
    _ = &config_1;
    _ = &config_1;
    stub_conflict_calls += 1;
    return stub_conflict_result != @as(c_int, 0);
}

pub export fn check_mouse_binding_conflicts(arg_config_1: [*c]Config) bool {
    var config_1 = arg_config_1;
    _ = &config_1;
    _ = &config_1;
    stub_conflict_calls += 1;
    return @as(c_int, 0) != 0;
}

pub export fn check_axis_binding_conflicts(arg_config_1: [*c]Config) bool {
    var config_1 = arg_config_1;
    _ = &config_1;
    _ = &config_1;
    stub_conflict_calls += 1;
    return @as(c_int, 0) != 0;
}

pub export fn check_switch_binding_conflicts(arg_config_1: [*c]Config) bool {
    var config_1 = arg_config_1;
    _ = &config_1;
    _ = &config_1;
    stub_conflict_calls += 1;
    return @as(c_int, 0) != 0;
}

pub export fn check_gesture_binding_conflicts(arg_config_1: [*c]Config) bool {
    var config_1 = arg_config_1;
    _ = &config_1;
    _ = &config_1;
    stub_conflict_calls += 1;
    return @as(c_int, 0) != 0;
}

pub export fn config_error_store_begin() void {
    stub_store_begin_calls += 1;
}

pub export fn config_error_store_end() void {
    stub_store_end_calls += 1;
}

pub export fn config_error_nag_update() void {
    stub_nag_update_calls += 1;
}

pub export fn xkb_keymap_new_from_names(arg_context: ?*struct_xkb_context, arg_names: [*c]const struct_xkb_rule_names, arg_flags: enum_xkb_keymap_compile_flags) ?*struct_xkb_keymap {
    var context = arg_context;
    _ = &context;
    var names = arg_names;
    _ = &names;
    var flags = arg_flags;
    _ = &flags;
    _ = &context;
    _ = &names;
    _ = &flags;
    return stub_keymap_new;
}

pub export fn xkb_keymap_unref(arg_keymap: ?*struct_xkb_keymap) void {
    var keymap = arg_keymap;
    _ = &keymap;
    _ = &keymap;
    stub_keymap_unref_calls += 1;
}

pub export fn xkb_keysym_get_name(arg_keysym: xkb_keysym_t, arg_buffer: [*c]u8, arg_size: usize) c_int {
    var keysym = arg_keysym;
    _ = &keysym;
    var buffer = arg_buffer;
    _ = &buffer;
    var size = arg_size;
    _ = &size;
    _ = &keysym;
    if ((buffer != null) and (size > @as(usize, 0))) {
        _ = snprintf(buffer, size, "%s", @as([*c]u8, @ptrCast(@alignCast(&stub_keysym_name))));
    }
    return 0;
}

pub export fn change_vt(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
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
