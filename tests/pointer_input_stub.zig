const std = @import("std");
const cc_ = @import("cc");
const ffi_ = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const AcwmBarDecoration = cc_.AcwmBarDecoration;
const Arg = cc_.Arg;
const Client = cc_.Client;
const Config = cc_.Config;
const DecorateDrawData = cc_.DecorateDrawData;
const DwindleNode = cc_.DwindleNode;
const KeyMode = cc_.KeyMode;
const LayerSurface = cc_.LayerSurface;
const Monitor = cc_.Monitor;
const ResizeOpts = cc_.ResizeOpts;
const calloc = cc_.calloc;
const clockid_t = cc_.clockid_t;
const enum_ipc_watch_type = cc_.enum_ipc_watch_type;
const enum_wlr_edges = cc_.enum_wlr_edges;
const enum_wp_cursor_shape_device_v1_shape = cc_.enum_wp_cursor_shape_device_v1_shape;
const pixman_region32_t = cc_.pixman_region32_t;
const struct_AcwmServer = cc_.struct_AcwmServer;
const struct_blur_data = cc_.struct_blur_data;
const struct_timespec = cc_.struct_timespec;
const struct_wl_event_source = cc_.struct_wl_event_source;
const struct_wl_list = cc_.struct_wl_list;
const struct_wl_listener = cc_.struct_wl_listener;
const struct_wl_signal = cc_.struct_wl_signal;
const struct_wlr_box = cc_.struct_wlr_box;
const struct_wlr_cursor = cc_.struct_wlr_cursor;
const struct_wlr_drag_icon = cc_.struct_wlr_drag_icon;
const struct_wlr_input_device = cc_.struct_wlr_input_device;
const struct_wlr_output = cc_.struct_wlr_output;
const struct_wlr_pointer = cc_.struct_wlr_pointer;
const struct_wlr_pointer_constraint_v1 = cc_.struct_wlr_pointer_constraint_v1;
const struct_wlr_relative_pointer_manager_v1 = cc_.struct_wlr_relative_pointer_manager_v1;
const struct_wlr_scene_node = cc_.struct_wlr_scene_node;
const struct_wlr_scene_tree = cc_.struct_wlr_scene_tree;
const struct_wlr_seat = cc_.struct_wlr_seat;
const struct_wlr_surface = cc_.struct_wlr_surface;
const struct_wlr_xcursor_manager = cc_.struct_wlr_xcursor_manager;
const struct_xkb_rule_names = cc_.struct_xkb_rule_names;

const struct_wlr_drag_60 = cc_.struct_wlr_drag;
const struct_wlr_data_source_59 = cc_.struct_wlr_data_source;
const zeroes = std.mem.zeroes;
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
}

pub export var stub_reinsert_prev: c_int = 0;

pub export var stub_reinsert_next: c_int = 0;

pub export fn wl_list_safe_reinsert_prev(arg_a: [*c]struct_wl_list, arg_b: [*c]struct_wl_list) void {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    _ = &a;
    _ = &b;
    stub_reinsert_prev += 1;
}

pub export fn wl_list_safe_reinsert_next(arg_a: [*c]struct_wl_list, arg_b: [*c]struct_wl_list) void {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    _ = &a;
    _ = &b;
    stub_reinsert_next += 1;
}

pub export fn pointer_surface_scale(arg_c: [*c]Client) f64 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return 1.0;
}

pub export fn pointer_client_warp_box(arg_c: [*c]Client) struct_wlr_box {
    var c = arg_c;
    _ = &c;
    return c.*.geom;
}

pub export fn pointer_locked_constraint_applies(arg_c: [*c]Client, arg_k: ?*struct_wlr_pointer_constraint_v1) bool {
    var c = arg_c;
    _ = &c;
    var k = arg_k;
    _ = &k;
    _ = &c;
    _ = &k;
    return true;
}

pub export fn pointer_follow_constraint_hint(arg_k: ?*struct_wlr_pointer_constraint_v1, arg_c: [*c]Client) void {
    var k = arg_k;
    _ = &k;
    var c = arg_c;
    _ = &c;
    _ = &k;
    _ = &c;
}

pub export fn pointer_confine_rule_client() [*c]Client {
    return null;
}

pub export fn pointer_constraint_surface_visible(arg_k: ?*struct_wlr_pointer_constraint_v1) bool {
    var k = arg_k;
    _ = &k;
    _ = &k;
    return false;
}

pub export fn pointer_confine_client(arg_out: [*c]?*struct_wlr_pointer_constraint_v1) [*c]Client {
    var out = arg_out;
    _ = &out;
    _ = &out;
    return null;
}

pub export fn pointer_constrain_cursor(arg_k: ?*struct_wlr_pointer_constraint_v1) void {
    var k = arg_k;
    _ = &k;
    _ = &k;
}

pub export fn pointer_warp_to_constraint_hint() void {}

pub export var stub_is_unmanaged: c_int = 0;

pub export var stub_wants_focus: c_int = 0;

pub export fn client_is_unmanaged(arg_c: [*c]Client) i32 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_is_unmanaged;
}

pub export fn client_wants_focus(arg_c: [*c]Client) i32 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_wants_focus;
}

pub export var stub_surface: struct_wlr_surface = @import("std").mem.zeroes(struct_wlr_surface);

pub export fn client_surface(arg_c: [*c]Client) [*c]struct_wlr_surface {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return &stub_surface;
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

pub export var stub_set_floating_calls: c_int = 0;

pub export fn client_set_floating(arg_c: [*c]Client, arg_f: i32) void {
    var c = arg_c;
    _ = &c;
    var f = arg_f;
    _ = &f;
    _ = &c;
    _ = &f;
    stub_set_floating_calls += 1;
}

pub export var stub_set_monitor_calls: c_int = 0;

pub export var stub_set_monitor_client: [*c]Client = null;

pub export var stub_set_monitor_arg: [*c]Monitor = null;

pub export fn client_set_monitor(arg_c: [*c]Client, arg_m: [*c]Monitor, arg_tags_1: u32, arg_focus: bool) void {
    var c = arg_c;
    _ = &c;
    var m = arg_m;
    _ = &m;
    var tags_1 = arg_tags_1;
    _ = &tags_1;
    var focus = arg_focus;
    _ = &focus;
    _ = &tags_1;
    _ = &focus;
    stub_set_monitor_calls += 1;
    stub_set_monitor_client = c;
    stub_set_monitor_arg = m;
}

pub export var stub_oldmon_calls: c_int = 0;

pub export fn client_update_oldmonname_record(arg_c: [*c]Client, arg_m: [*c]Monitor) void {
    var c = arg_c;
    _ = &c;
    var m = arg_m;
    _ = &m;
    _ = &c;
    _ = &m;
    stub_oldmon_calls += 1;
}

pub export var stub_drop_area_calls: c_int = 0;

pub export fn client_set_drop_area(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_drop_area_calls += 1;
}

pub export fn client_group_active(arg_c: [*c]Client) [*c]Client {
    var c = arg_c;
    _ = &c;
    return c;
}

pub export var stub_group_leave_calls: c_int = 0;

pub export var stub_group_join_calls: c_int = 0;

pub export fn client_group_leave(arg_c: [*c]Client) bool {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_group_leave_calls += 1;
    return true;
}

pub export fn client_group_join(arg_c: [*c]Client, arg_t: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    var t = arg_t;
    _ = &t;
    _ = &c;
    _ = &t;
    stub_group_join_calls += 1;
}

pub export var stub_decorate_click_calls: c_int = 0;

pub export fn client_handle_decorate_click(arg_b: [*c]AcwmBarDecoration) void {
    var b = arg_b;
    _ = &b;
    _ = &b;
    stub_decorate_click_calls += 1;
}

pub export var stub_exit_stack_calls: c_int = 0;

pub export fn exit_scroller_stack(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_exit_stack_calls += 1;
}

pub export var stub_size_per_calls: c_int = 0;

pub export fn set_size_per(arg_m: [*c]Monitor, arg_c: [*c]Client, arg_s: bool) void {
    var m = arg_m;
    _ = &m;
    var c = arg_c;
    _ = &c;
    var s = arg_s;
    _ = &s;
    _ = &m;
    _ = &c;
    _ = &s;
    stub_size_per_calls += 1;
}

pub export var stub_resize_calls: c_int = 0;

pub export var stub_resize_geo: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box);

pub export var stub_resize_opts: ResizeOpts = @import("std").mem.zeroes(ResizeOpts);

pub export fn resize(arg_c: [*c]Client, arg_g: struct_wlr_box, arg_o: ResizeOpts) void {
    var c = arg_c;
    _ = &c;
    var g = arg_g;
    _ = &g;
    var o = arg_o;
    _ = &o;
    _ = &c;
    stub_resize_calls += 1;
    stub_resize_geo = g;
    stub_resize_opts = o;
}

pub export var stub_resize_tile_calls: c_int = 0;

pub export fn resize_tile_client(arg_c: [*c]Client, arg_i: bool, arg_x: f64, arg_y: f64, arg_t: u32) void {
    var c = arg_c;
    _ = &c;
    var i = arg_i;
    _ = &i;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    var t = arg_t;
    _ = &t;
    _ = &c;
    _ = &i;
    _ = &x;
    _ = &y;
    _ = &t;
    stub_resize_tile_calls += 1;
}

pub export var stub_snap_calls: c_int = 0;

pub export fn apply_window_snap(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_snap_calls += 1;
}

pub export var stub_monitor_at: [*c]Monitor = null;

pub export fn monitor_at_point(arg_x: f64, arg_y: f64) [*c]Monitor {
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = &x;
    _ = &y;
    return stub_monitor_at;
}

pub export var stub_selected_calls: c_int = 0;

pub export var stub_selected_arg: [*c]Monitor = null;

pub export fn set_selected_monitor(arg_m: [*c]Monitor) void {
    var m = arg_m;
    _ = &m;
    stub_selected_calls += 1;
    stub_selected_arg = m;
    if (m != null) {
        server.selected_monitor = m;
    }
}

pub export fn drag_refresh_interval_ms(arg_m: [*c]Monitor) u32 {
    var m = arg_m;
    _ = &m;
    _ = &m;
    return 0;
}

pub export var stub_scroller_layout: bool = false;

pub export fn is_scroller_layout(arg_m: [*c]Monitor) bool {
    var m = arg_m;
    _ = &m;
    _ = &m;
    return stub_scroller_layout;
}

pub export fn get_client_tag_idx(arg_c: [*c]const Client) u32 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return 0;
}

pub export var stub_drop_tile_calls: c_int = 0;

pub export fn scroller_drop_tile(arg_c: [*c]Client, arg_t: [*c]Client, arg_v: i32) void {
    var c = arg_c;
    _ = &c;
    var t = arg_t;
    _ = &t;
    var v = arg_v;
    _ = &v;
    _ = &c;
    _ = &t;
    _ = &v;
    stub_drop_tile_calls += 1;
}

pub export var stub_dwindle_calls: c_int = 0;

pub export fn dwindle_insert(arg_root: [*c]?*DwindleNode, arg_c: [*c]Client, arg_t: [*c]Client, arg_r: f32, arg_b: bool, arg_h: bool, arg_s: bool) void {
    var root = arg_root;
    _ = &root;
    var c = arg_c;
    _ = &c;
    var t = arg_t;
    _ = &t;
    var r = arg_r;
    _ = &r;
    var b = arg_b;
    _ = &b;
    var h = arg_h;
    _ = &h;
    var s = arg_s;
    _ = &s;
    _ = &root;
    _ = &c;
    _ = &t;
    _ = &r;
    _ = &b;
    _ = &h;
    _ = &s;
    stub_dwindle_calls += 1;
}

pub export var stub_arrange_calls: c_int = 0;

pub export fn arrange(arg_m: [*c]Monitor, arg_a: bool, arg_v: bool) void {
    var m = arg_m;
    _ = &m;
    var a = arg_a;
    _ = &a;
    var v = arg_v;
    _ = &v;
    _ = &m;
    _ = &a;
    _ = &v;
    stub_arrange_calls += 1;
}

pub export var stub_layer_focus_calls: c_int = 0;

pub export fn layer_focus(arg_l: ?*LayerSurface) void {
    var l = arg_l;
    _ = &l;
    _ = &l;
    stub_layer_focus_calls += 1;
}

pub export var stub_kill_calls: c_int = 0;

pub export fn pending_kill_client(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_kill_calls += 1;
}

pub export fn switcher_client_at(arg_x: f64, arg_y: f64) [*c]Client {
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = &x;
    _ = &y;
    return null;
}

pub export fn switcher_is_active() bool {
    return false;
}

pub export fn switcher_close() void {}

pub export fn switcher_commit_client(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
}

pub export fn bar_handle_button_press(arg_x: f64, arg_y: f64, arg_b: u32) bool {
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    var b = arg_b;
    _ = &b;
    _ = &x;
    _ = &y;
    _ = &b;
    return false;
}

pub export fn acwm_bar_decoration_close_contains(arg_b: [*c]AcwmBarDecoration, arg_x: f64, arg_y: f64) bool {
    var b = arg_b;
    _ = &b;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = &b;
    _ = &x;
    _ = &y;
    return false;
}

pub export fn acwm_bar_decoration_set_close_hover(arg_b: [*c]AcwmBarDecoration, arg_h: bool) void {
    var b = arg_b;
    _ = &b;
    var h = arg_h;
    _ = &h;
    _ = &b;
    _ = &h;
}

pub export fn acwm_scene_node_get_ignore_hit(arg_n: [*c]struct_wlr_scene_node) bool {
    var n = arg_n;
    _ = &n;
    _ = &n;
    return false;
}

pub export fn acwm_scene_node_set_ignore_hit(arg_n: [*c]struct_wlr_scene_node, arg_i: bool) void {
    var n = arg_n;
    _ = &n;
    var i = arg_i;
    _ = &i;
    _ = &n;
    _ = &i;
}

pub export var stub_node_at_calls: c_int = 0;

pub export var stub_node_surface: [*c]struct_wlr_surface = null;

pub export var stub_node_client: [*c]Client = null;

pub export var stub_node_bar: [*c]AcwmBarDecoration = null;

pub export var stub_node_x: f64 = @floatFromInt(@as(c_int, 0));

pub export var stub_node_y: f64 = @floatFromInt(@as(c_int, 0));

pub export fn node_at_point(arg_x: f64, arg_y: f64, arg_ps: [*c][*c]struct_wlr_surface, arg_pc: [*c][*c]Client, arg_pl: [*c]?*LayerSurface, arg_bar: [*c][*c]AcwmBarDecoration, arg_nx: [*c]f64, arg_ny: [*c]f64) void {
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    var ps = arg_ps;
    _ = &ps;
    var pc = arg_pc;
    _ = &pc;
    var pl = arg_pl;
    _ = &pl;
    var bar = arg_bar;
    _ = &bar;
    var nx = arg_nx;
    _ = &nx;
    var ny = arg_ny;
    _ = &ny;
    _ = &x;
    _ = &y;
    _ = &pl;
    stub_node_at_calls += 1;
    if (ps != null) {
        ps.* = stub_node_surface;
    }
    if (pc != null) {
        pc.* = stub_node_client;
    }
    if (bar != null) {
        bar.* = stub_node_bar;
    }
    if (nx != null) {
        nx.* = stub_node_x;
    }
    if (ny != null) {
        ny.* = stub_node_y;
    }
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

pub export var stub_ipc_calls: c_int = 0;

pub export fn ipc_notify_device_event(arg_d: [*c]struct_wlr_input_device) void {
    var d = arg_d;
    _ = &d;
    _ = &d;
    stub_ipc_calls += 1;
}

pub export var stub_activity_calls: c_int = 0;

pub export fn acwm_notify_activity(arg_s: [*c]struct_wlr_seat) void {
    var s = arg_s;
    _ = &s;
    _ = &s;
    stub_activity_calls += 1;
}

pub export var stub_printstatus_calls: c_int = 0;

pub export fn printstatus(arg_t: enum_ipc_watch_type) void {
    var t = arg_t;
    _ = &t;
    _ = &t;
    stub_printstatus_calls += 1;
}

pub export var stub_trackpad_drag: bool = false;

pub export fn trackpad_gesture_drag_active() bool {
    return stub_trackpad_drag;
}

pub export var stub_trackpad_disabled: bool = false;

pub export fn check_trackpad_disabled(arg_p: [*c]struct_wlr_pointer) bool {
    var p = arg_p;
    _ = &p;
    _ = &p;
    return stub_trackpad_disabled;
}

pub export var stub_mods: u32 = 0;

pub export fn keyboard_hard_modifiers() u32 {
    return stub_mods;
}

pub export var stub_cancel_release_calls: c_int = 0;

pub export fn keyboard_cancel_pending_release_bind() void {
    stub_cancel_release_calls += 1;
}

pub export var stub_seat_device_calls: c_int = 0;

pub export fn seat_device_add(arg_d: [*c]struct_wlr_input_device) void {
    var d = arg_d;
    _ = &d;
    _ = &d;
    stub_seat_device_calls += 1;
}

pub export var stub_toggle_hotarea_calls: c_int = 0;

pub export fn toggle_hotarea(arg_x: i32, arg_y: i32) void {
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = &x;
    _ = &y;
    stub_toggle_hotarea_calls += 1;
}

pub export var stub_attach_calls: c_int = 0;

pub export fn wlr_cursor_attach_input_device(arg_c: [*c]struct_wlr_cursor, arg_d: [*c]struct_wlr_input_device) void {
    var c = arg_c;
    _ = &c;
    var d = arg_d;
    _ = &d;
    _ = &c;
    _ = &d;
    stub_attach_calls += 1;
}

pub export var stub_toggle_overview_calls: c_int = 0;

pub export fn toggle_overview(arg_a: [*c]const Arg) i32 {
    var a = arg_a;
    _ = &a;
    _ = &a;
    stub_toggle_overview_calls += 1;
    return 0;
}

pub export var stub_move_calls: c_int = 0;

pub export var stub_move_x: f64 = @floatFromInt(@as(c_int, 0));

pub export var stub_move_y: f64 = @floatFromInt(@as(c_int, 0));

pub export fn wlr_cursor_move(arg_c: [*c]struct_wlr_cursor, arg_d: [*c]struct_wlr_input_device, arg_dx: f64, arg_dy: f64) void {
    var c = arg_c;
    _ = &c;
    var d = arg_d;
    _ = &d;
    var dx = arg_dx;
    _ = &dx;
    var dy = arg_dy;
    _ = &dy;
    _ = &c;
    _ = &d;
    stub_move_calls += 1;
    stub_move_x = dx;
    stub_move_y = dy;
}

pub export var stub_warp_closest_calls: c_int = 0;

pub export var stub_warp_closest_x: f64 = @floatFromInt(@as(c_int, 0));

pub export var stub_warp_closest_y: f64 = @floatFromInt(@as(c_int, 0));

pub export fn wlr_cursor_warp_closest(arg_c: [*c]struct_wlr_cursor, arg_d: [*c]struct_wlr_input_device, arg_x: f64, arg_y: f64) void {
    var c = arg_c;
    _ = &c;
    var d = arg_d;
    _ = &d;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = &c;
    _ = &d;
    stub_warp_closest_calls += 1;
    stub_warp_closest_x = x;
    stub_warp_closest_y = y;
}

pub export var stub_xcursor_calls: c_int = 0;

pub export var stub_xcursor_name: [*c]const u8 = null;

pub export fn wlr_cursor_set_xcursor(arg_c: [*c]struct_wlr_cursor, arg_m: ?*struct_wlr_xcursor_manager, arg_n: [*c]const u8) void {
    var c = arg_c;
    _ = &c;
    var m = arg_m;
    _ = &m;
    var n = arg_n;
    _ = &n;
    _ = &c;
    _ = &m;
    stub_xcursor_calls += 1;
    stub_xcursor_name = n;
}

pub export var stub_set_surface_calls: c_int = 0;

pub export fn wlr_cursor_set_surface(arg_c: [*c]struct_wlr_cursor, arg_s: [*c]struct_wlr_surface, arg_x: i32, arg_y: i32) void {
    var c = arg_c;
    _ = &c;
    var s = arg_s;
    _ = &s;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = &c;
    _ = &s;
    _ = &x;
    _ = &y;
    stub_set_surface_calls += 1;
}

pub export var stub_unset_image_calls: c_int = 0;

pub export fn wlr_cursor_unset_image(arg_c: [*c]struct_wlr_cursor) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_unset_image_calls += 1;
}

pub export fn wlr_cursor_shape_v1_name(arg_s: enum_wp_cursor_shape_device_v1_shape) [*c]const u8 {
    var s = arg_s;
    _ = &s;
    _ = &s;
    return "shape";
}

pub export var stub_map_input_calls: c_int = 0;

pub export fn wlr_cursor_map_input_to_output(arg_c: [*c]struct_wlr_cursor, arg_d: [*c]struct_wlr_input_device, arg_o: [*c]struct_wlr_output) void {
    var c = arg_c;
    _ = &c;
    var d = arg_d;
    _ = &d;
    var o = arg_o;
    _ = &o;
    _ = &c;
    _ = &d;
    _ = &o;
    stub_map_input_calls += 1;
}

pub export var stub_resize_name: [*c]const u8 = "resize";

pub export fn wlr_xcursor_get_resize_name(arg_e: enum_wlr_edges) [*c]const u8 {
    var e = arg_e;
    _ = &e;
    _ = &e;
    return stub_resize_name;
}

pub export var stub_clear_focus_calls: c_int = 0;

pub export var stub_notify_clear_calls: c_int = 0;

pub export fn wlr_seat_pointer_clear_focus(arg_s: [*c]struct_wlr_seat) void {
    var s = arg_s;
    _ = &s;
    _ = &s;
    stub_clear_focus_calls += 1;
}

pub export fn wlr_seat_pointer_notify_clear_focus(arg_s: [*c]struct_wlr_seat) void {
    var s = arg_s;
    _ = &s;
    _ = &s;
    stub_notify_clear_calls += 1;
}

pub export var stub_enter_calls: c_int = 0;

pub export fn wlr_seat_pointer_notify_enter(arg_s: [*c]struct_wlr_seat, arg_surf: [*c]struct_wlr_surface, arg_x: f64, arg_y: f64) void {
    var s = arg_s;
    _ = &s;
    var surf = arg_surf;
    _ = &surf;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = &s;
    _ = &surf;
    _ = &x;
    _ = &y;
    stub_enter_calls += 1;
}

pub export var stub_motion_calls: c_int = 0;

pub export fn wlr_seat_pointer_notify_motion(arg_s: [*c]struct_wlr_seat, arg_t: u32, arg_x: f64, arg_y: f64) void {
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = &s;
    _ = &t;
    _ = &x;
    _ = &y;
    stub_motion_calls += 1;
}

pub export var stub_validate_serial: bool = true;

pub export fn wlr_seat_validate_pointer_grab_serial(arg_s: [*c]struct_wlr_seat, arg_o: [*c]struct_wlr_surface, arg_serial: u32) bool {
    var s = arg_s;
    _ = &s;
    var o = arg_o;
    _ = &o;
    var serial = arg_serial;
    _ = &serial;
    _ = &s;
    _ = &o;
    _ = &serial;
    return stub_validate_serial;
}

pub export var stub_start_drag_calls: c_int = 0;

pub export fn wlr_seat_start_pointer_drag(arg_s: [*c]struct_wlr_seat, arg_d: ?*struct_wlr_drag_60, arg_serial: u32) void {
    var s = arg_s;
    _ = &s;
    var d = arg_d;
    _ = &d;
    var serial = arg_serial;
    _ = &serial;
    _ = &s;
    _ = &d;
    _ = &serial;
    stub_start_drag_calls += 1;
}

pub export var stub_source_destroy_calls: c_int = 0;

pub export fn wlr_data_source_destroy(arg_s: ?*struct_wlr_data_source_59) void {
    var s = arg_s;
    _ = &s;
    _ = &s;
    stub_source_destroy_calls += 1;
}

pub export fn wlr_scene_drag_icon_create(arg_p: [*c]struct_wlr_scene_tree, arg_i: ?*struct_wlr_drag_icon) [*c]struct_wlr_scene_tree {
    var p = arg_p;
    _ = &p;
    var i = arg_i;
    _ = &i;
    _ = &p;
    _ = &i;
    return @ptrFromInt(@as(usize, @intCast(@as(c_int, 28672))));
}

pub export var stub_node_pos_calls: c_int = 0;

pub export fn wlr_scene_node_set_position(arg_n: [*c]struct_wlr_scene_node, arg_x: i32, arg_y: i32) void {
    var n = arg_n;
    _ = &n;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = &n;
    _ = &x;
    _ = &y;
    stub_node_pos_calls += 1;
}

pub export var stub_rel_motion_calls: c_int = 0;

pub export fn wlr_relative_pointer_manager_v1_send_relative_motion(arg_m: ?*struct_wlr_relative_pointer_manager_v1, arg_s: [*c]struct_wlr_seat, arg_t: u64, arg_dx: f64, arg_dy: f64, arg_ux: f64, arg_uy: f64) void {
    var m = arg_m;
    _ = &m;
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    var dx = arg_dx;
    _ = &dx;
    var dy = arg_dy;
    _ = &dy;
    var ux = arg_ux;
    _ = &ux;
    var uy = arg_uy;
    _ = &uy;
    _ = &m;
    _ = &s;
    _ = &t;
    _ = &dx;
    _ = &dy;
    _ = &ux;
    _ = &uy;
    stub_rel_motion_calls += 1;
}

pub export var stub_confine_result: bool = false;

pub export fn wlr_region_confine(arg_r: [*c]pixman_region32_t, arg_x1: f64, arg_y1_1: f64, arg_x2: f64, arg_y2: f64, arg_x: [*c]f64, arg_y: [*c]f64) bool {
    var r = arg_r;
    _ = &r;
    var x1 = arg_x1;
    _ = &x1;
    var y1_1 = arg_y1_1;
    _ = &y1_1;
    var x2 = arg_x2;
    _ = &x2;
    var y2 = arg_y2;
    _ = &y2;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = &r;
    _ = &x1;
    _ = &y1_1;
    _ = &x2;
    _ = &y2;
    _ = &x;
    _ = &y;
    return stub_confine_result;
}

pub export var stub_timer_calls: c_int = 0;

pub export var stub_timer_ms: i32 = 0;

pub export fn wl_event_source_timer_update(arg_s: ?*struct_wl_event_source, arg_ms: i32) c_int {
    var s = arg_s;
    _ = &s;
    var ms = arg_ms;
    _ = &ms;
    _ = &s;
    stub_timer_calls += 1;
    stub_timer_ms = ms;
    return 0;
}

pub export fn clock_gettime(arg_id: clockid_t, arg_tp: [*c]struct_timespec) c_int {
    var id = arg_id;
    _ = &id;
    var tp = arg_tp;
    _ = &tp;
    _ = &id;
    tp.*.tv_sec = 1;
    tp.*.tv_nsec = 500000000;
    return 0;
}

pub export fn ecalloc(arg_n: usize, arg_s: usize) ?*anyopaque {
    var n = arg_n;
    _ = &n;
    var s = arg_s;
    _ = &s;
    return calloc(n, s);
}

pub export var stub_mouse_func_calls: c_int = 0;

pub export fn stub_mouse_func(arg_a: [*c]const Arg) i32 {
    var a = arg_a;
    _ = &a;
    _ = &a;
    stub_mouse_func_calls += 1;
    return 0;
}

pub export var stub_handle_icon_destroy: c_int = 0;

pub export fn handle_drag_icon_destroy(arg_l: [*c]struct_wl_listener, arg_d: ?*anyopaque) void {
    var l = arg_l;
    _ = &l;
    var d = arg_d;
    _ = &d;
    _ = &l;
    _ = &d;
    stub_handle_icon_destroy += 1;
}

pub export fn menu_is_open() bool { return false; }
pub export fn menu_handle_button(arg_x: f64, arg_y: f64, arg_b: u32) bool { _ = arg_x; _ = arg_y; _ = arg_b; return false; }
pub export fn menu_handle_motion(arg_x: f64, arg_y: f64) bool { _ = arg_x; _ = arg_y; return false; }
