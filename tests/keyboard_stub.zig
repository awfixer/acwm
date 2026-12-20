const std = @import("std");
const cc = @import("cc");
const ffi = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const Arg = cc.Arg;
const Client = cc.Client;
const Config = cc.Config;
const DecorateDrawData = cc.DecorateDrawData;
const KeyMode = cc.KeyMode;
const KeyboardGroup = cc.KeyboardGroup;
const LayerSurface = cc.LayerSurface;
const Monitor = cc.Monitor;
const calloc = cc.calloc;
const enum_ipc_watch_type = cc.enum_ipc_watch_type;
const memset = cc.memset;
const struct_AcwmServer = cc.struct_AcwmServer;
const struct_blur_data = cc.struct_blur_data;
const struct_libinput_device = cc.struct_libinput_device;
const struct_wl_event_loop = cc.struct_wl_event_loop;
const struct_wl_event_source = cc.struct_wl_event_source;
const struct_wl_list = cc.struct_wl_list;
const struct_wl_listener = cc.struct_wl_listener;
const struct_wl_signal = cc.struct_wl_signal;
const struct_wlr_box = cc.struct_wlr_box;
const struct_wlr_input_device = cc.struct_wlr_input_device;
const struct_wlr_keyboard = cc.struct_wlr_keyboard;
const struct_wlr_keyboard_group = cc.struct_wlr_keyboard_group;
const struct_wlr_keyboard_key_event = cc.struct_wlr_keyboard_key_event;
const struct_wlr_keyboard_modifiers = cc.struct_wlr_keyboard_modifiers;
const struct_wlr_keyboard_shortcuts_inhibitor_v1 = cc.struct_wlr_keyboard_shortcuts_inhibitor_v1;
const struct_wlr_scene_tree = cc.struct_wlr_scene_tree;
const struct_wlr_seat = cc.struct_wlr_seat;
const struct_wlr_surface = cc.struct_wlr_surface;
const struct_wlr_xdg_surface = cc.struct_wlr_xdg_surface;
const struct_wlr_xwayland_surface = cc.struct_wlr_xwayland_surface;
const struct_xkb_keymap = cc.struct_xkb_keymap;
const struct_xkb_rule_names = cc.struct_xkb_rule_names;
const wl_event_loop_timer_func_t = ffi.wl_event_loop_timer_func_t;

pub export fn ecalloc(arg_n: usize, arg_s: usize) ?*anyopaque {
    var n = arg_n;
    _ = &n;
    var s = arg_s;
    _ = &s;
    return calloc(n, s);
}

pub export fn ipc_notify_device_event(arg_d: [*c]struct_wlr_input_device) void {
    var d = arg_d;
    _ = &d;
    _ = &d;
}

pub export const xkb_fallback_rules: struct_xkb_rule_names = struct_xkb_rule_names{
    .rules = null,
    .model = null,
    .layout = null,
    .variant = null,
    .options = null,
};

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

pub export var stub_list_insert_calls: c_int = 0;

pub export var stub_list_remove_calls: c_int = 0;

pub export fn wl_list_init(arg_l: [*c]struct_wl_list) void {
    var l = arg_l;
    _ = &l;
    l.*.next = l;
    l.*.prev = l;
}

pub export fn wl_list_insert(arg_l: [*c]struct_wl_list, arg_e: [*c]struct_wl_list) void {
    var l = arg_l;
    _ = &l;
    var e = arg_e;
    _ = &e;
    e.*.next = e;
    e.*.prev = e;
    if (l != null) {
        e.*.next = l.*.next;
        e.*.prev = l;
        l.*.next.*.prev = e;
        l.*.next = e;
    }
    stub_list_insert_calls += 1;
}

pub export fn wl_list_remove(arg_e: [*c]struct_wl_list) void {
    var e = arg_e;
    _ = &e;
    if ((e.*.prev != null) and (e.*.next != null)) {
        e.*.prev.*.next = e.*.next;
        e.*.next.*.prev = e.*.prev;
    }
    e.*.next = e;
    e.*.prev = e;
    stub_list_remove_calls += 1;
}

pub export var stub_is_libinput: bool = true;

pub export var stub_libinput_device: ?*struct_libinput_device = @ptrFromInt(@as(usize, @intCast(@as(c_int, 20480))));

pub export var stub_vendor: c_int = 4660;

pub export var stub_product: c_int = 22136;

pub export var stub_tap_fingers: c_int = 0;

pub export fn wlr_input_device_is_libinput(arg_d: [*c]struct_wlr_input_device) bool {
    var d = arg_d;
    _ = &d;
    _ = &d;
    return stub_is_libinput;
}

pub export fn wlr_libinput_get_device_handle(arg_d: [*c]struct_wlr_input_device) ?*struct_libinput_device {
    var d = arg_d;
    _ = &d;
    _ = &d;
    return stub_libinput_device;
}

pub export fn libinput_device_get_id_vendor(arg_d: ?*struct_libinput_device) c_int {
    var d = arg_d;
    _ = &d;
    _ = &d;
    return stub_vendor;
}

pub export fn libinput_device_get_id_product(arg_d: ?*struct_libinput_device) c_int {
    var d = arg_d;
    _ = &d;
    _ = &d;
    return stub_product;
}

pub export fn libinput_device_config_tap_get_finger_count(arg_d: ?*struct_libinput_device) c_int {
    var d = arg_d;
    _ = &d;
    _ = &d;
    return stub_tap_fingers;
}

pub export var stub_seat_device_add_calls: c_int = 0;

pub export fn seat_device_add(arg_d: [*c]struct_wlr_input_device) void {
    var d = arg_d;
    _ = &d;
    _ = &d;
    stub_seat_device_add_calls += 1;
}

pub export var stub_input_destroy_calls: c_int = 0;

pub export fn handle_input_device_destroy(arg_l: [*c]struct_wl_listener, arg_d: ?*anyopaque) void {
    var l = arg_l;
    _ = &l;
    var d = arg_d;
    _ = &d;
    _ = &l;
    _ = &d;
    stub_input_destroy_calls += 1;
}

pub export var stub_set_keymap_calls: c_int = 0;

pub export var stub_set_keymap_arg: ?*struct_xkb_keymap = null;

pub export fn wlr_keyboard_set_keymap(arg_kb: [*c]struct_wlr_keyboard, arg_km: ?*struct_xkb_keymap) bool {
    var kb = arg_kb;
    _ = &kb;
    var km = arg_km;
    _ = &km;
    _ = &kb;
    stub_set_keymap_calls += 1;
    stub_set_keymap_arg = km;
    kb.*.keymap = km;
    return true;
}

pub export var stub_notify_mods_calls: c_int = 0;

pub export var stub_notify_mods_locked: u32 = 0;

pub export fn wlr_keyboard_notify_modifiers(arg_kb: [*c]struct_wlr_keyboard, arg_dep: u32, arg_lat: u32, arg_lock: u32, arg_grp: u32) void {
    var kb = arg_kb;
    _ = &kb;
    var dep = arg_dep;
    _ = &dep;
    var lat = arg_lat;
    _ = &lat;
    var lock = arg_lock;
    _ = &lock;
    var grp = arg_grp;
    _ = &grp;
    _ = &kb;
    _ = &dep;
    _ = &lat;
    _ = &grp;
    stub_notify_mods_calls += 1;
    stub_notify_mods_locked = lock;
}

pub export var stub_repeat_info_calls: c_int = 0;

pub export var stub_repeat_rate: c_int = 0;

pub export var stub_repeat_delay: c_int = 0;

pub export fn wlr_keyboard_set_repeat_info(arg_kb: [*c]struct_wlr_keyboard, arg_rate: i32, arg_delay: i32) void {
    var kb = arg_kb;
    _ = &kb;
    var rate = arg_rate;
    _ = &rate;
    var delay = arg_delay;
    _ = &delay;
    _ = &kb;
    stub_repeat_info_calls += 1;
    stub_repeat_rate = rate;
    stub_repeat_delay = delay;
}

pub export var stub_group_keyboard: [*c]struct_wlr_keyboard = null;

pub export var stub_standalone_keyboard: [*c]struct_wlr_keyboard = null;

pub export var stub_group_mods: u32 = 0;

pub export var stub_standalone_mods: u32 = 0;

pub export fn wlr_keyboard_get_modifiers(arg_kb: [*c]struct_wlr_keyboard) u32 {
    var kb = arg_kb;
    _ = &kb;
    if (kb == stub_group_keyboard) return stub_group_mods;
    if (kb == stub_standalone_keyboard) return stub_standalone_mods;
    return 0;
}

pub export var stub_wlr_group: struct_wlr_keyboard_group = @import("std").mem.zeroes(struct_wlr_keyboard_group);

pub export fn wlr_keyboard_group_create() [*c]struct_wlr_keyboard_group {
    _ = memset(@ptrCast(@alignCast(&stub_wlr_group)), 0, @sizeOf(@TypeOf(stub_wlr_group)));
    return &stub_wlr_group;
}

pub export var stub_group_add_calls: c_int = 0;

pub export fn wlr_keyboard_group_add_keyboard(arg_g: [*c]struct_wlr_keyboard_group, arg_kb: [*c]struct_wlr_keyboard) bool {
    var g = arg_g;
    _ = &g;
    var kb = arg_kb;
    _ = &kb;
    _ = &g;
    _ = &kb;
    stub_group_add_calls += 1;
    return true;
}

pub export var stub_group_destroy_calls: c_int = 0;

pub export fn wlr_keyboard_group_destroy(arg_g: [*c]struct_wlr_keyboard_group) void {
    var g = arg_g;
    _ = &g;
    _ = &g;
    stub_group_destroy_calls += 1;
}

pub export var stub_seat_keyboard: [*c]struct_wlr_keyboard = null;

pub export fn wlr_seat_get_keyboard(arg_s: [*c]struct_wlr_seat) [*c]struct_wlr_keyboard {
    var s = arg_s;
    _ = &s;
    _ = &s;
    return stub_seat_keyboard;
}

pub export var stub_set_seat_keyboard_calls: c_int = 0;

pub export var stub_set_seat_keyboard_arg: [*c]struct_wlr_keyboard = null;

pub export fn wlr_seat_set_keyboard(arg_s: [*c]struct_wlr_seat, arg_kb: [*c]struct_wlr_keyboard) void {
    var s = arg_s;
    _ = &s;
    var kb = arg_kb;
    _ = &kb;
    _ = &s;
    stub_set_seat_keyboard_calls += 1;
    stub_set_seat_keyboard_arg = kb;
    stub_seat_keyboard = kb;
}

pub export var stub_keyboard_enter_calls: c_int = 0;

pub export var stub_keyboard_enter_surface: [*c]struct_wlr_surface = null;

pub export fn wlr_seat_keyboard_enter(arg_s: [*c]struct_wlr_seat, arg_surf: [*c]struct_wlr_surface, arg_keys: [*c]const u32, arg_n: usize, arg_m: [*c]const struct_wlr_keyboard_modifiers) void {
    var s = arg_s;
    _ = &s;
    var surf = arg_surf;
    _ = &surf;
    var keys = arg_keys;
    _ = &keys;
    var n = arg_n;
    _ = &n;
    var m = arg_m;
    _ = &m;
    _ = &s;
    _ = &keys;
    _ = &n;
    _ = &m;
    stub_keyboard_enter_calls += 1;
    stub_keyboard_enter_surface = surf;
}

pub export var stub_send_key_calls: c_int = 0;

pub export fn wlr_seat_keyboard_send_key(arg_s: [*c]struct_wlr_seat, arg_t: u32, arg_k: u32, arg_st: u32) void {
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    var k = arg_k;
    _ = &k;
    var st = arg_st;
    _ = &st;
    _ = &s;
    _ = &t;
    _ = &k;
    _ = &st;
    stub_send_key_calls += 1;
}

pub export var stub_notify_key_calls: c_int = 0;

pub export var stub_notify_key_code: u32 = 0;

pub export var stub_notify_key_state: u32 = 0;

pub export fn wlr_seat_keyboard_notify_key(arg_s: [*c]struct_wlr_seat, arg_t: u32, arg_k: u32, arg_st: u32) void {
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    var k = arg_k;
    _ = &k;
    var st = arg_st;
    _ = &st;
    _ = &s;
    _ = &t;
    stub_notify_key_calls += 1;
    stub_notify_key_code = k;
    stub_notify_key_state = st;
}

pub export var stub_seat_notify_mods_calls: c_int = 0;

pub export fn wlr_seat_keyboard_notify_modifiers(arg_s: [*c]struct_wlr_seat, arg_m: [*c]const struct_wlr_keyboard_modifiers) void {
    var s = arg_s;
    _ = &s;
    var m = arg_m;
    _ = &m;
    _ = &s;
    _ = &m;
    stub_seat_notify_mods_calls += 1;
}

pub export var stub_xdg_surface: [*c]struct_wlr_xdg_surface = null;

pub export fn wlr_xdg_surface_try_from_wlr_surface(arg_s: [*c]struct_wlr_surface) [*c]struct_wlr_xdg_surface {
    var s = arg_s;
    _ = &s;
    _ = &s;
    return stub_xdg_surface;
}

pub export var stub_xwayland_surface: [*c]struct_wlr_xwayland_surface = null;

pub export fn wlr_xwayland_surface_try_from_wlr_surface(arg_s: [*c]struct_wlr_surface) [*c]struct_wlr_xwayland_surface {
    var s = arg_s;
    _ = &s;
    _ = &s;
    return stub_xwayland_surface;
}

pub export var stub_inhibitor_activate_calls: c_int = 0;

pub export fn wlr_keyboard_shortcuts_inhibitor_v1_activate(arg_i: [*c]struct_wlr_keyboard_shortcuts_inhibitor_v1) void {
    var i = arg_i;
    _ = &i;
    _ = &i;
    stub_inhibitor_activate_calls += 1;
}

pub export var stub_timer_update_calls: c_int = 0;

pub export var stub_timer_ms: i32 = 0;

pub export fn wl_event_source_timer_update(arg_s: ?*struct_wl_event_source, arg_ms: i32) c_int {
    var s = arg_s;
    _ = &s;
    var ms = arg_ms;
    _ = &ms;
    _ = &s;
    stub_timer_update_calls += 1;
    stub_timer_ms = ms;
    return 0;
}

pub export var stub_timer_remove_calls: c_int = 0;

pub export fn wl_event_source_remove(arg_s: ?*struct_wl_event_source) c_int {
    var s = arg_s;
    _ = &s;
    _ = &s;
    stub_timer_remove_calls += 1;
    return 0;
}

pub export fn wl_event_loop_add_timer(arg_l: ?*struct_wl_event_loop, arg_func: wl_event_loop_timer_func_t, arg_data: ?*anyopaque) ?*struct_wl_event_source {
    var l = arg_l;
    _ = &l;
    var func = arg_func;
    _ = &func;
    var data = arg_data;
    _ = &data;
    _ = &l;
    _ = &func;
    _ = &data;
    return @ptrFromInt(@as(usize, @intCast(@as(c_int, 39321))));
}

pub export var stub_focus_top_client: [*c]Client = null;

pub export fn client_focus_top(arg_m: ?*Monitor) [*c]Client {
    var m = arg_m;
    _ = &m;
    _ = &m;
    return stub_focus_top_client;
}

pub export var stub_appid: [*c]const u8 = "app";

pub export var stub_title: [*c]const u8 = "title";

pub export fn client_get_appid(arg_c: [*c]Client) [*c]const u8 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_appid;
}

pub export fn client_get_title(arg_c: [*c]Client) [*c]const u8 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_title;
}

pub export var stub_client_surface: [*c]struct_wlr_surface = @ptrFromInt(@as(usize, @intCast(@as(c_int, 24576))));

pub export fn client_surface(arg_c: [*c]Client) [*c]struct_wlr_surface {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_client_surface;
}

pub export var stub_focus_calls: c_int = 0;

pub export fn client_focus(arg_c: [*c]Client, arg_lift: i32) void {
    var c = arg_c;
    _ = &c;
    var lift = arg_lift;
    _ = &lift;
    _ = &c;
    _ = &lift;
    stub_focus_calls += 1;
}

pub export var stub_regex_match: bool = false;

pub export fn regex_match(arg_p: [*c]const u8, arg_s: [*c]const u8) i32 {
    var p = arg_p;
    _ = &p;
    var s = arg_s;
    _ = &s;
    _ = &p;
    _ = &s;
    return @intFromBool(stub_regex_match);
}

pub export var stub_toplevel_result: i32 = -@as(c_int, 1);

pub export var stub_toplevel_client: [*c]Client = null;

pub export fn toplevel_from_wlr_surface(arg_s: [*c]struct_wlr_surface, arg_pc: [*c][*c]Client, arg_pl: [*c]?*LayerSurface) i32 {
    var s = arg_s;
    _ = &s;
    var pc = arg_pc;
    _ = &pc;
    var pl = arg_pl;
    _ = &pl;
    _ = &s;
    if (pc != null) {
        pc.* = stub_toplevel_client;
    }
    if (pl != null) {
        pl.* = null;
    }
    return stub_toplevel_result;
}

pub export var stub_activity_calls: c_int = 0;

pub export fn acwm_notify_activity(arg_s: [*c]struct_wlr_seat) void {
    var s = arg_s;
    _ = &s;
    _ = &s;
    stub_activity_calls += 1;
}

pub export var stub_hide_cursor_calls: c_int = 0;

pub export fn pointer_hide_cursor(arg_d: ?*anyopaque) i32 {
    var d = arg_d;
    _ = &d;
    _ = &d;
    stub_hide_cursor_calls += 1;
    return 0;
}

pub export var stub_session_missing: bool = false;

pub export var stub_session_restore_calls: c_int = 0;

pub export fn session_lock_focus_missing() bool {
    return stub_session_missing;
}

pub export fn session_lock_focus_restore() void {
    stub_session_restore_calls += 1;
}

pub export var stub_switcher_active: bool = false;

pub export var stub_switcher_close_calls: c_int = 0;

pub export var stub_switcher_commit_calls: c_int = 0;

pub export fn switcher_is_active() bool {
    return stub_switcher_active;
}

pub export fn switcher_close() void {
    stub_switcher_close_calls += 1;
}

pub export fn switcher_commit() void {
    stub_switcher_commit_calls += 1;
}

pub export var stub_toggle_overview_calls: c_int = 0;

pub export var stub_toggle_jump_calls: c_int = 0;

pub export var stub_overview_arg: Arg = @import("std").mem.zeroes(Arg);

pub export fn toggle_overview(arg_a: [*c]const Arg) i32 {
    var a = arg_a;
    _ = &a;
    stub_toggle_overview_calls += 1;
    if (a != null) {
        stub_overview_arg = a.*;
    }
    return 0;
}

pub export fn toggle_jump(arg_a: [*c]const Arg) i32 {
    var a = arg_a;
    _ = &a;
    _ = &a;
    stub_toggle_jump_calls += 1;
    return 0;
}

pub export var stub_printstatus_calls: c_int = 0;

pub export fn printstatus(arg_t: enum_ipc_watch_type) void {
    var t = arg_t;
    _ = &t;
    _ = &t;
    stub_printstatus_calls += 1;
}

pub export var stub_forward_key: bool = false;

pub export var stub_forward_mods: bool = false;

pub export fn acwm_im_keyboard_grab_forward_key(arg_g: [*c]KeyboardGroup, arg_e: [*c]struct_wlr_keyboard_key_event) bool {
    var g = arg_g;
    _ = &g;
    var e = arg_e;
    _ = &e;
    _ = &g;
    _ = &e;
    return stub_forward_key;
}

pub export fn acwm_im_keyboard_grab_forward_modifiers(arg_g: [*c]KeyboardGroup) bool {
    var g = arg_g;
    _ = &g;
    _ = &g;
    return stub_forward_mods;
}

pub export var stub_error_calls: c_int = 0;

pub export var stub_die_calls: c_int = 0;

pub export var stub_keybinding_calls: c_int = 0;

pub export var stub_keybinding_result: i32 = 0;

pub export fn stub_keybinding_func(arg_a: [*c]const Arg) i32 {
    var a = arg_a;
    _ = &a;
    _ = &a;
    stub_keybinding_calls += 1;
    return stub_keybinding_result;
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

export fn stub_die(fmt: [*c]const u8, message: [*c]const u8) callconv(.c) noreturn {
    _ = fmt;
    _ = message;
    stub_die_calls += 1;
    std.process.exit(1);
}

pub export fn menu_is_open() bool { return false; }
pub export fn menu_handle_key(arg_s: u32) bool { _ = arg_s; return false; }
