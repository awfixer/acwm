const std = @import("std");
const cc = @import("cc");
const ffi = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const Arg = cc.Arg;
const Config = cc.Config;
const DecorateDrawData = cc.DecorateDrawData;
const KeyMode = cc.KeyMode;
const Monitor = cc.Monitor;
const calloc = cc.calloc;
const enum_wlr_color_named_primaries = cc.enum_wlr_color_named_primaries;
const free = cc.free;
const struct_AcwmServer = cc.struct_AcwmServer;
const struct_blur_data = cc.struct_blur_data;
const struct_wl_display = cc.struct_wl_display;
const struct_wl_list = cc.struct_wl_list;
const struct_wl_listener = cc.struct_wl_listener;
const struct_wl_signal = cc.struct_wl_signal;
const struct_wlr_box = cc.struct_wlr_box;
const struct_wlr_color_primaries = cc.struct_wlr_color_primaries;
const struct_wlr_damage_ring = cc.struct_wlr_damage_ring;
const struct_wlr_ext_workspace_group_handle_v1 = cc.struct_wlr_ext_workspace_group_handle_v1;
const struct_wlr_ext_workspace_handle_v1 = cc.struct_wlr_ext_workspace_handle_v1;
const struct_wlr_ext_workspace_manager_v1 = cc.struct_wlr_ext_workspace_manager_v1;
const struct_wlr_output = cc.struct_wlr_output;
const struct_wlr_output_image_description = cc.struct_wlr_output_image_description;
const struct_wlr_output_state = cc.struct_wlr_output_state;
const struct_wlr_scene_output = cc.struct_wlr_scene_output;
const struct_wlr_scene_tree = cc.struct_wlr_scene_tree;
const struct_xkb_rule_names = cc.struct_xkb_rule_names;

pub export var tags: [31][*c]const u8 = [1][*c]const u8{
    null,
} ++ @as([30][*c]const u8, @splat(null));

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

pub export fn wl_list_append(arg_l: [*c]struct_wl_list, arg_e: [*c]struct_wl_list) void {
    var l = arg_l;
    _ = &l;
    var e = arg_e;
    _ = &e;
    e.*.prev = l.*.prev;
    e.*.next = l;
    l.*.prev.*.next = e;
    l.*.prev = e;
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

pub export fn ecalloc(arg_n: usize, arg_s: usize) ?*anyopaque {
    var n = arg_n;
    _ = &n;
    var s = arg_s;
    _ = &s;
    return calloc(n, s);
}

pub export var stub_switch_calls: c_int = 0;

pub export var stub_switch_tags: u32 = 0;

pub export fn client_switch_view(arg_a: [*c]const Arg, arg_animate: bool) i32 {
    var a = arg_a;
    _ = &a;
    var animate = arg_animate;
    _ = &animate;
    _ = &animate;
    stub_switch_calls += 1;
    stub_switch_tags = a.*.ui;
    return 0;
}

pub export var stub_toggle_view_calls: c_int = 0;

pub export var stub_toggle_view_tags: u32 = 0;

pub export var stub_toggle_view_i: i32 = 0;

pub export fn toggle_view(arg_a: [*c]const Arg) i32 {
    var a = arg_a;
    _ = &a;
    stub_toggle_view_calls += 1;
    stub_toggle_view_tags = a.*.ui;
    stub_toggle_view_i = a.*.i;
    return 0;
}

pub export var stub_overview_calls: c_int = 0;

pub export fn toggle_overview(arg_a: [*c]const Arg) i32 {
    var a = arg_a;
    _ = &a;
    _ = &a;
    stub_overview_calls += 1;
    return 0;
}

pub export var stub_tag_status: u32 = 0;

pub export fn get_tag_status(arg_tag_1: u32, arg_m: [*c]Monitor) u32 {
    var tag_1 = arg_tag_1;
    _ = &tag_1;
    var m = arg_m;
    _ = &m;
    _ = &tag_1;
    _ = &m;
    return stub_tag_status;
}

pub export var stub_active_tagset: u32 = 0;

pub export fn get_monitor_active_tagset(arg_m: [*c]const Monitor) u32 {
    var m = arg_m;
    _ = &m;
    _ = &m;
    return stub_active_tagset;
}

pub export var stub_manager: struct_wlr_ext_workspace_manager_v1 = @import("std").mem.zeroes(struct_wlr_ext_workspace_manager_v1);

pub export fn wlr_ext_workspace_manager_v1_create(arg_d: ?*struct_wl_display, arg_v: u32) [*c]struct_wlr_ext_workspace_manager_v1 {
    var d = arg_d;
    _ = &d;
    var v = arg_v;
    _ = &v;
    _ = &d;
    _ = &v;
    return &stub_manager;
}

pub export var stub_handle_create_calls: c_int = 0;

pub export var stub_handle_destroy_calls: c_int = 0;

pub export var stub_group_calls: c_int = 0;

pub export var stub_name_calls: c_int = 0;

pub export var stub_hidden_calls: c_int = 0;

pub export var stub_urgent_calls: c_int = 0;

pub export var stub_active_calls: c_int = 0;

pub export var stub_last_hidden: c_int = -@as(c_int, 1);

pub export var stub_last_urgent: c_int = -@as(c_int, 1);

pub export var stub_last_active: c_int = -@as(c_int, 1);

pub export fn wlr_ext_workspace_handle_v1_create(arg_m: [*c]struct_wlr_ext_workspace_manager_v1, arg_name: [*c]const u8, arg_caps: u32) [*c]struct_wlr_ext_workspace_handle_v1 {
    var m = arg_m;
    _ = &m;
    var name = arg_name;
    _ = &name;
    var caps = arg_caps;
    _ = &caps;
    _ = &m;
    _ = &name;
    _ = &caps;
    stub_handle_create_calls += 1;
    return @ptrCast(@alignCast(calloc(1, @sizeOf(struct_wlr_ext_workspace_handle_v1))));
}

pub export fn wlr_ext_workspace_handle_v1_destroy(arg_h: [*c]struct_wlr_ext_workspace_handle_v1) void {
    var h = arg_h;
    _ = &h;
    stub_handle_destroy_calls += 1;
    free(@ptrCast(@alignCast(h)));
}

pub export fn wlr_ext_workspace_handle_v1_set_group(arg_h: [*c]struct_wlr_ext_workspace_handle_v1, arg_g: [*c]struct_wlr_ext_workspace_group_handle_v1) void {
    var h = arg_h;
    _ = &h;
    var g = arg_g;
    _ = &g;
    _ = &h;
    _ = &g;
    stub_group_calls += 1;
}

pub export fn wlr_ext_workspace_handle_v1_set_name(arg_h: [*c]struct_wlr_ext_workspace_handle_v1, arg_n: [*c]const u8) void {
    var h = arg_h;
    _ = &h;
    var n = arg_n;
    _ = &n;
    _ = &h;
    _ = &n;
    stub_name_calls += 1;
}

pub export fn wlr_ext_workspace_handle_v1_set_hidden(arg_h: [*c]struct_wlr_ext_workspace_handle_v1, arg_v: bool) void {
    var h = arg_h;
    _ = &h;
    var v = arg_v;
    _ = &v;
    _ = &h;
    stub_hidden_calls += 1;
    stub_last_hidden = @intFromBool(v);
}

pub export fn wlr_ext_workspace_handle_v1_set_urgent(arg_h: [*c]struct_wlr_ext_workspace_handle_v1, arg_v: bool) void {
    var h = arg_h;
    _ = &h;
    var v = arg_v;
    _ = &v;
    _ = &h;
    stub_urgent_calls += 1;
    stub_last_urgent = @intFromBool(v);
}

pub export fn wlr_ext_workspace_handle_v1_set_active(arg_h: [*c]struct_wlr_ext_workspace_handle_v1, arg_v: bool) void {
    var h = arg_h;
    _ = &h;
    var v = arg_v;
    _ = &v;
    _ = &h;
    stub_active_calls += 1;
    stub_last_active = @intFromBool(v);
}

pub export var stub_render_format_calls: c_int = 0;

pub export fn wlr_output_state_set_render_format(arg_s: [*c]struct_wlr_output_state, arg_f: u32) void {
    var s = arg_s;
    _ = &s;
    var f = arg_f;
    _ = &f;
    _ = &s;
    _ = &f;
    stub_render_format_calls += 1;
}

pub export var stub_test_state: bool = true;

pub export fn wlr_output_test_state(arg_o: [*c]struct_wlr_output, arg_s: [*c]const struct_wlr_output_state) bool {
    var o = arg_o;
    _ = &o;
    var s = arg_s;
    _ = &s;
    _ = &o;
    _ = &s;
    return stub_test_state;
}

pub export var stub_image_desc_calls: c_int = 0;

pub export var stub_image_desc_null: c_int = 0;

pub export var stub_last_desc: struct_wlr_output_image_description = @import("std").mem.zeroes(struct_wlr_output_image_description);

pub export fn wlr_output_state_set_image_description(arg_s: [*c]struct_wlr_output_state, arg_d: [*c]const struct_wlr_output_image_description) bool {
    var s = arg_s;
    _ = &s;
    var d = arg_d;
    _ = &d;
    _ = &s;
    stub_image_desc_calls += 1;
    if (!(d != null)) {
        stub_image_desc_null = 1;
    } else {
        stub_image_desc_null = 0;
        stub_last_desc = d.*;
    }
    return true;
}

pub export var stub_schedule_calls: c_int = 0;

pub export fn wlr_output_schedule_frame(arg_o: [*c]struct_wlr_output) void {
    var o = arg_o;
    _ = &o;
    _ = &o;
    stub_schedule_calls += 1;
}

pub export fn wlr_output_effective_resolution(arg_o: [*c]struct_wlr_output, arg_w: [*c]i32, arg_h: [*c]i32) void {
    var o = arg_o;
    _ = &o;
    var w = arg_w;
    _ = &w;
    var h = arg_h;
    _ = &h;
    _ = &o;
    w.* = 1920;
    h.* = 1080;
}

pub export var stub_state_finish_calls: c_int = 0;

pub export var stub_state_init_calls: c_int = 0;

pub export fn wlr_output_state_finish(arg_s: [*c]struct_wlr_output_state) void {
    var s = arg_s;
    _ = &s;
    _ = &s;
    stub_state_finish_calls += 1;
}

pub export fn wlr_output_state_init(arg_s: [*c]struct_wlr_output_state) void {
    var s = arg_s;
    _ = &s;
    _ = &s;
    stub_state_init_calls += 1;
}

pub export var stub_damage_calls: c_int = 0;

pub export fn wlr_damage_ring_add_whole(arg_r: [*c]struct_wlr_damage_ring) void {
    var r = arg_r;
    _ = &r;
    _ = &r;
    stub_damage_calls += 1;
}

pub export fn wlr_color_primaries_from_named(arg_p: [*c]struct_wlr_color_primaries, arg_n: enum_wlr_color_named_primaries) void {
    var p = arg_p;
    _ = &p;
    var n = arg_n;
    _ = &n;
    _ = &n;
    p.*.red.x = @floatFromInt(@as(c_int, 1));
}

pub export var stub_commit_ok: bool = true;

pub export var stub_commit_calls: c_int = 0;

pub export fn acwm_scene_output_commit(arg_o: [*c]struct_wlr_scene_output, arg_s: [*c]struct_wlr_output_state) bool {
    var o = arg_o;
    _ = &o;
    var s = arg_s;
    _ = &s;
    _ = &o;
    _ = &s;
    stub_commit_calls += 1;
    return stub_commit_ok;
}

pub export var stub_error_calls: c_int = 0;

export fn stub_acwm_error_impl(log: bool, verbosity: c_uint, file: [*c]const u8, line: c_int, fmt: [*c]const u8, message: [*c]const u8) callconv(.c) void {
    _ = log;
    _ = verbosity;
    _ = file;
    _ = line;
    _ = fmt;
    stub_error_calls += 1;
    _ = message;
}
