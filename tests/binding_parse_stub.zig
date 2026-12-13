const std = @import("std");
const cc = @import("cc");
const ffi = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const Arg = cc.Arg;
const Config = cc.Config;
const DecorateDrawData = cc.DecorateDrawData;
const enum_xkb_context_flags = ffi.enum_xkb_context_flags;
const enum_xkb_keymap_compile_flags = ffi.enum_xkb_keymap_compile_flags;
const enum_xkb_keysym_flags = ffi.enum_xkb_keysym_flags;
const struct_blur_data = cc.struct_blur_data;
const struct_xkb_context = cc.struct_xkb_context;
const struct_xkb_keymap = cc.struct_xkb_keymap;
const struct_xkb_rule_names = cc.struct_xkb_rule_names;
const xkb_keycode_t = cc.xkb_keycode_t;
const xkb_keysym_t = cc.xkb_keysym_t;
const xkb_layout_index_t = cc.xkb_layout_index_t;
const xkb_level_index_t = cc.xkb_level_index_t;
const server = &cc.server;

pub export var config: Config = Config{
    .animations = 0,
    .layer_animations = 0,
    .animation_type_open = 0,
    .animation_type_close = 0,
    .layer_animation_type_open = 0,
    .layer_animation_type_close = 0,
    .animation_fade_in = 0,
    .animation_fade_out = 0,
    .tag_animation_direction = 0,
    .zoom_initial_ratio = 0,
    .zoom_end_ratio = 0,
    .fadein_begin_opacity = 0,
    .fadeout_begin_opacity = 0,
    .animation_duration_move = 0,
    .animation_duration_open = 0,
    .animation_duration_tag = 0,
    .animation_duration_close = 0,
    .animation_duration_focus = 0,
    .animation_curve_move = @import("std").mem.zeroes([4]f64),
    .animation_curve_open = @import("std").mem.zeroes([4]f64),
    .animation_curve_tag = @import("std").mem.zeroes([4]f64),
    .animation_curve_close = @import("std").mem.zeroes([4]f64),
    .animation_curve_focus = @import("std").mem.zeroes([4]f64),
    .animation_curve_opafadein = @import("std").mem.zeroes([4]f64),
    .animation_curve_opafadeout = @import("std").mem.zeroes([4]f64),
    .scroller_structs = 0,
    .scroller_default_proportion = 0,
    .scroller_default_proportion_single = 0,
    .scroller_ignore_proportion_single = 0,
    .scroller_focus_center = 0,
    .scroller_prefer_center = 0,
    .scroller_prefer_overspread = 0,
    .edge_scroller_pointer_focus = 0,
    .edge_scroller_focus_allow_speed = 0,
    .focus_cross_monitor = 0,
    .focusdir_only_zone_overlap = 0,
    .exchange_cross_monitor = 0,
    .scratchpad_cross_monitor = 0,
    .focus_cross_tag = 0,
    .view_current_to_back = 0,
    .no_border_when_single = 0,
    .no_radius_when_single = 0,
    .monocle_no_border = 0,
    .monocle_no_gap = 0,
    .snap_distance = 0,
    .enable_floating_snap = 0,
    .float_full_to_top = 0,
    .drag_tile_to_tile = 0,
    .drag_tile_small = 0,
    .swipe_min_threshold = 0,
    .gesture_live = 0,
    .gesture_swipe_distance = 0,
    .gesture_swipe_cancel_ratio = 0,
    .gesture_swipe_min_speed_to_force = 0,
    .focused_opacity = 0,
    .unfocused_opacity = 0,
    .scroller_proportion_preset = null,
    .scroller_proportion_preset_count = 0,
    .circle_layout = null,
    .circle_layout_count = 0,
    .new_is_master = 0,
    .default_mfact = 0,
    .default_nmaster = 0,
    .tag_num = 0,
    .tag_gather = 0,
    .center_master_overspread = 0,
    .center_when_single_stack = 0,
    .dwindle_vsplit = 0,
    .dwindle_hsplit = 0,
    .dwindle_preserve_split = 0,
    .dwindle_smart_split = 0,
    .dwindle_smart_resize = 0,
    .dwindle_drop_simple_split = 0,
    .dwindle_manual_split = 0,
    .dwindle_split_ratio = 0,
    .hotarea_size = 0,
    .hotarea_corner = 0,
    .enable_hotarea = 0,
    .hotarea_disable_on_fullscreen = 0,
    .overviewgappi = 0,
    .overviewgappo = 0,
    .overcircle_center_ratio = 0,
    .jump_labels = null,
    .cursor_hide_timeout = 0,
    .cursor_hide_on_keypress = 0,
    .axis_bind_apply_timeout = 0,
    .focus_on_activate = 0,
    .idleinhibit_ignore_visible = 0,
    .idleinhibit_when_fullscreen = 0,
    .idle_after = 0,
    .idle_command = null,
    .resume_command = null,
    .sloppyfocus = 0,
    .warpcursor = 0,
    .drag_corner = 0,
    .drag_warp_cursor = 0,
    .enable_border_resize = 0,
    .border_resize_size = 0,
    .repeat_rate = 0,
    .repeat_delay = 0,
    .numlockon = 0,
    .send_events_mode = 0,
    .mouse_natural_scrolling = 0,
    .mouse_accel_profile = 0,
    .mouse_accel_speed = 0,
    .axis_scroll_factor = 0,
    .mouse_left_handed = 0,
    .mouse_middle_button_emulation = 0,
    .mouse_scroll_method = 0,
    .mouse_scroll_button = 0,
    .mouse_click_method = 0,
    .mouse_send_events_mode = 0,
    .trackpad_natural_scrolling = 0,
    .trackpad_accel_profile = 0,
    .trackpad_accel_speed = 0,
    .trackpad_scroll_factor = 0,
    .disable_trackpad = 0,
    .tap_to_click = 0,
    .tap_and_drag = 0,
    .drag_lock = 0,
    .button_map = 0,
    .trackpad_left_handed = 0,
    .trackpad_middle_button_emulation = 0,
    .trackpad_disable_while_typing = 0,
    .trackpad_scroll_method = 0,
    .trackpad_scroll_button = 0,
    .trackpad_click_method = 0,
    .trackpad_send_events_mode = 0,
    .touch_enable = 0,
    .touch_enable_mouse_emulation = 0,
    .blur = 0,
    .blur_layer = 0,
    .blur_optimized = 0,
    .border_radius = 0,
    .blur_params = @import("std").mem.zeroes(struct_blur_data),
    .shadows = 0,
    .shadow_only_floating = 0,
    .layer_shadows = 0,
    .shadows_size = 0,
    .shadows_blur = 0,
    .shadows_position_x = 0,
    .shadows_position_y = 0,
    .shadowscolor = @import("std").mem.zeroes([4]f32),
    .dim_enable = 0,
    .dim_focused_color = @import("std").mem.zeroes([4]f32),
    .dim_unfocused_color = @import("std").mem.zeroes([4]f32),
    .smartgaps = 0,
    .monocle_tab_mode = 0,
    .deck_tab_mode = 0,
    .gappih = 0,
    .gappiv = 0,
    .gappoh = 0,
    .gappov = 0,
    .special_gappih = 0,
    .special_gappiv = 0,
    .special_gappoh = 0,
    .special_gappov = 0,
    .borderpx = 0,
    .group_bar_height = 0,
    .tab_bar_height = 0,
    .bar_enable = 0,
    .bar_height = 0,
    .bar_top_gap = 0,
    .bar_lr_gap = 0,
    .bar_corner_radius = 0,
    .bar_battery_interval = 0,
    .bar_tray_icon_size = 0,
    .bar_clock_format = null,
    .bar_bg_color = @import("std").mem.zeroes([4]f32),
    .bardata = @import("std").mem.zeroes(DecorateDrawData),
    .always_show_group_bar = 0,
    .group_bar_close_button_enable = 0,
    .group_bar_button_size = 0,
    .group_bar_button_margin = 0,
    .group_bar_button_color = @import("std").mem.zeroes([4]f32),
    .scratchpad_width_ratio = 0,
    .scratchpad_height_ratio = 0,
    .special_dim = 0,
    .rootcolor = @import("std").mem.zeroes([4]f32),
    .bordercolor = @import("std").mem.zeroes([4]f32),
    .dropcolor = @import("std").mem.zeroes([4]f32),
    .splitcolor = @import("std").mem.zeroes([4]f32),
    .focuscolor = @import("std").mem.zeroes([4]f32),
    .maximizescreencolor = @import("std").mem.zeroes([4]f32),
    .urgentcolor = @import("std").mem.zeroes([4]f32),
    .scratchpadcolor = @import("std").mem.zeroes([4]f32),
    .globalcolor = @import("std").mem.zeroes([4]f32),
    .overlaycolor = @import("std").mem.zeroes([4]f32),
    .log_level = 0,
    .capslock = 0,
    .tag_rules = null,
    .tag_rules_count = 0,
    .layer_rules = null,
    .layer_rules_count = 0,
    .window_rules = null,
    .window_rules_count = 0,
    .monitor_rules = null,
    .monitor_rules_count = 0,
    .device_rules = null,
    .device_rules_count = 0,
    .key_bindings = null,
    .key_bindings_count = 0,
    .mouse_bindings = null,
    .mouse_bindings_count = 0,
    .axis_bindings = null,
    .axis_bindings_count = 0,
    .switch_bindings = null,
    .switch_bindings_count = 0,
    .gesture_bindings = null,
    .gesture_bindings_count = 0,
    .env = null,
    .env_count = 0,
    .vars = null,
    .vars_count = 0,
    .exec = null,
    .exec_count = 0,
    .exec_once = null,
    .exec_once_count = 0,
    .cursor_theme = null,
    .cursor_size = 0,
    .single_scratchpad = 0,
    .xwayland_persistence = 0,
    .xwayland_ignore_scale = 0,
    .syncobj_enable = 0,
    .tag_carousel = 0,
    .allow_tearing = 0,
    .allow_shortcuts_inhibit = 0,
    .disable_middle_paste = 0,
    .allow_lock_transparent = 0,
    .auto_reload_config = 0,
    .xkb_rules = @import("std").mem.zeroes(struct_xkb_rule_names),
    .xkb_rules_rules = @import("std").mem.zeroes([128]u8),
    .xkb_rules_model = @import("std").mem.zeroes([128]u8),
    .xkb_rules_layout = @import("std").mem.zeroes([128]u8),
    .xkb_rules_variant = @import("std").mem.zeroes([128]u8),
    .xkb_rules_options = @import("std").mem.zeroes([128]u8),
    .keymode = @import("std").mem.zeroes([28]u8),
    .ctx = null,
    .keymap = null,
    .jumplabeldata = @import("std").mem.zeroes(DecorateDrawData),
    .groupbardata = @import("std").mem.zeroes(DecorateDrawData),
    .tabbardata = @import("std").mem.zeroes(DecorateDrawData),
    .hdr_depth = 0,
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

pub export var stub_keymap: ?*struct_xkb_keymap = @ptrFromInt(@as(usize, @intCast(@as(c_int, 1))));

pub export var stub_min_keycode: xkb_keycode_t = 1;

pub export var stub_max_keycode: xkb_keycode_t = 3;

pub export var stub_levels: xkb_level_index_t = 1;

pub export var stub_match_keycode: c_int = 2;

pub export var stub_scan_sym: xkb_keysym_t = 97;

pub export var stub_keysym_from_name: xkb_keysym_t = 97;

pub export var stub_utf32_keysym: xkb_keysym_t = 97;

pub export var stub_unref_calls: c_int = 0;

pub export var stub_direction: i32 = 0;

pub export var stub_circle_direction: i32 = 0;

pub export var stub_overcircle_direction: i32 = 0;

pub export var stub_force: i32 = 0;

pub export var stub_tag_mask: u32 = 0;

pub export var stub_num_type: u32 = 0;

pub export var stub_monitor_arg: i32 = 0;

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

pub export fn parse_direction(arg_str: [*c]const u8) i32 {
    var str = arg_str;
    _ = &str;
    _ = &str;
    return stub_direction;
}

pub export fn parse_circle_direction(arg_str: [*c]const u8) i32 {
    var str = arg_str;
    _ = &str;
    _ = &str;
    return stub_circle_direction;
}

pub export fn parse_overcircle_direction(arg_str: [*c]const u8) i32 {
    var str = arg_str;
    _ = &str;
    _ = &str;
    return stub_overcircle_direction;
}

pub export fn parse_force(arg_str: [*c]const u8) i32 {
    var str = arg_str;
    _ = &str;
    _ = &str;
    return stub_force;
}

pub export fn parse_tag_mask(arg_str: [*c]u8) u32 {
    var str = arg_str;
    _ = &str;
    _ = &str;
    return stub_tag_mask;
}

pub export fn parse_num_type(arg_str: [*c]u8) u32 {
    var str = arg_str;
    _ = &str;
    _ = &str;
    return stub_num_type;
}

pub export fn parse_monitor_arg(arg_str: [*c]const u8) i32 {
    var str = arg_str;
    _ = &str;
    _ = &str;
    return stub_monitor_arg;
}

pub export fn xkb_context_new(arg_flags: enum_xkb_context_flags) ?*struct_xkb_context {
    var flags = arg_flags;
    _ = &flags;
    _ = &flags;
    return @ptrFromInt(@as(usize, @intCast(@as(c_int, 1))));
}

pub export fn xkb_context_unref(arg_context: ?*struct_xkb_context) void {
    var context = arg_context;
    _ = &context;
    _ = &context;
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
    return stub_keymap;
}

pub export fn xkb_keymap_unref(arg_keymap: ?*struct_xkb_keymap) void {
    var keymap = arg_keymap;
    _ = &keymap;
    _ = &keymap;
    stub_unref_calls += 1;
}

pub export fn xkb_keymap_min_keycode(arg_keymap: ?*struct_xkb_keymap) xkb_keycode_t {
    var keymap = arg_keymap;
    _ = &keymap;
    _ = &keymap;
    return stub_min_keycode;
}

pub export fn xkb_keymap_max_keycode(arg_keymap: ?*struct_xkb_keymap) xkb_keycode_t {
    var keymap = arg_keymap;
    _ = &keymap;
    _ = &keymap;
    return stub_max_keycode;
}

pub export fn xkb_keymap_num_levels_for_key(arg_keymap: ?*struct_xkb_keymap, arg_key: xkb_keycode_t, arg_layout: xkb_layout_index_t) xkb_level_index_t {
    var keymap = arg_keymap;
    _ = &keymap;
    var key = arg_key;
    _ = &key;
    var layout = arg_layout;
    _ = &layout;
    _ = &keymap;
    _ = &key;
    _ = &layout;
    return stub_levels;
}

pub export fn xkb_keymap_key_get_syms_by_level(arg_keymap: ?*struct_xkb_keymap, arg_key: xkb_keycode_t, arg_layout: xkb_layout_index_t, arg_level: xkb_level_index_t, arg_syms_out: [*c][*c]const xkb_keysym_t) c_int {
    var keymap = arg_keymap;
    _ = &keymap;
    var key = arg_key;
    _ = &key;
    var layout = arg_layout;
    _ = &layout;
    var level = arg_level;
    _ = &level;
    var syms_out = arg_syms_out;
    _ = &syms_out;
    _ = &keymap;
    _ = &layout;
    _ = &level;
    const static_local_syms = struct {
        var syms: [1]xkb_keysym_t = @import("std").mem.zeroes([1]xkb_keysym_t);
    };
    _ = &static_local_syms;
    static_local_syms.syms[@as(c_int, 0)] = if (key == @as(xkb_keycode_t, @bitCast(@as(c_int, stub_match_keycode)))) stub_scan_sym else @as(xkb_keysym_t, 0);
    syms_out.* = @ptrCast(@alignCast(&static_local_syms.syms));
    return 1;
}

pub export fn xkb_keymap_num_layouts(arg_keymap: ?*struct_xkb_keymap) xkb_layout_index_t {
    var keymap = arg_keymap;
    _ = &keymap;
    _ = &keymap;
    return 1;
}

pub export fn xkb_utf32_to_keysym(arg_ucs: u32) xkb_keysym_t {
    var ucs = arg_ucs;
    _ = &ucs;
    _ = &ucs;
    return stub_utf32_keysym;
}

pub export fn xkb_keysym_from_name(arg_name: [*c]const u8, arg_flags: enum_xkb_keysym_flags) xkb_keysym_t {
    var name = arg_name;
    _ = &name;
    var flags = arg_flags;
    _ = &flags;
    _ = &name;
    _ = &flags;
    return stub_keysym_from_name;
}

pub export fn bind_to_view(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn center_window(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn change_vt(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn combo_view(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn create_virtual_output(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn destroy_all_virtual_output(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn disable_monitor(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn dwindle_split_horizontal(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn dwindle_split_vertical(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn dwindle_toggle_current_split(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn dwindle_toggle_split_direction(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn enable_monitor(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn enter_overview(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn exchange_client(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn exchange_stack_client(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn focus_by_id(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn focus_direction(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn focus_last(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn focus_monitor(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn focus_stack(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn focus_window_or_workspace(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn group_focus(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn group_join(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn group_leave(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn inc_nmaster(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn increase_gaps(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn kill_client(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn leave_overview(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn load_config_file(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn minimize_window(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn move_client(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn move_resize(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn move_window(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn over_circle(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn quit(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn reload_config(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn resize_window(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn restore_minimized(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn scroller_stack(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn set_key_mode(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn set_layout(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn set_master_factor(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn set_proportion(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn setoption(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn sleep_monitor(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn sleep_toggle_monitor(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn smart_move_window(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn smart_resize_window(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn spawn(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn spawn_on_empty(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn spawn_shell(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn switch_keyboard_layout(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn switch_layout(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn switch_proportion_preset(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn switcher(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn tag(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn tag_cross_monitor(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn tag_monitor(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn tag_silent(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn tag_special_silent(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn tag_special_tag(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn tag_to_left(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn tag_to_right(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn toggle_all_floating(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn toggle_fake_fullscreen(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn toggle_floating(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn toggle_fullscreen(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn toggle_gaps(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn toggle_global(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn toggle_group_bar(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn toggle_hdr(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn toggle_jump(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn toggle_maximize_screen(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn toggle_monitor(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn toggle_named_scratchpad(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn toggle_overlay(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn toggle_overview(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn toggle_render_border(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn toggle_scratchpad(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn toggle_special_tag(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn toggle_tag(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn toggle_trackpad_enable(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn toggle_view(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn view_cross_monitor(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn view_insert(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn view_to_left(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn view_to_left_have_client(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn view_to_right(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn view_to_right_have_client(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn viewnext_have_client(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn viewprev_have_client(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn wakeup_monitor(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub export fn zoom(arg_arg: [*c]const Arg) i32 {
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
