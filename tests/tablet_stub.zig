const std = @import("std");
const cc_ = @import("cc");
const ffi_ = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const AcwmBarDecoration = cc_.AcwmBarDecoration;
const Client = cc_.Client;
const Config = cc_.Config;
const ConfigDeviceRule = cc_.ConfigDeviceRule;
const DecorateDrawData = cc_.DecorateDrawData;
const KeyMode = cc_.KeyMode;
const LIBINPUT_CONFIG_STATUS_SUCCESS = ffi_.LIBINPUT_CONFIG_STATUS_SUCCESS;
const LayerSurface = cc_.LayerSurface;
const Monitor = cc_.Monitor;
const enum_ipc_watch_type = cc_.enum_ipc_watch_type;
const enum_libinput_config_send_events_mode = ffi_.enum_libinput_config_send_events_mode;
const enum_libinput_config_status = ffi_.enum_libinput_config_status;
const enum_wl_pointer_button_state = cc_.enum_wl_pointer_button_state;
const enum_zwp_tablet_pad_v2_button_state = cc_.enum_zwp_tablet_pad_v2_button_state;
const link = cc_.link;
const struct_AcwmServer = cc_.struct_AcwmServer;
const struct_Monitor = cc_.struct_Monitor;
const struct_blur_data = cc_.struct_blur_data;
const struct_libinput_device = cc_.struct_libinput_device;
const struct_libinput_device_group = cc_.struct_libinput_device_group;
const struct_wl_client = cc_.struct_wl_client;
const struct_wl_list = cc_.struct_wl_list;
const struct_wl_listener = cc_.struct_wl_listener;
const struct_wl_resource = cc_.struct_wl_resource;
const struct_wl_signal = cc_.struct_wl_signal;
const struct_wlr_box = cc_.struct_wlr_box;
const struct_wlr_cursor = cc_.struct_wlr_cursor;
const struct_wlr_input_device = cc_.struct_wlr_input_device;
const struct_wlr_output = cc_.struct_wlr_output;
const struct_wlr_pointer_button_event = cc_.struct_wlr_pointer_button_event;
const struct_wlr_scene_tree = cc_.struct_wlr_scene_tree;
const struct_wlr_seat = cc_.struct_wlr_seat;
const struct_wlr_seat_client = cc_.struct_wlr_seat_client;
const struct_wlr_surface = cc_.struct_wlr_surface;
const struct_wlr_tablet = cc_.struct_wlr_tablet;
const struct_wlr_tablet_manager_v2 = cc_.struct_wlr_tablet_manager_v2;
const struct_wlr_tablet_pad = cc_.struct_wlr_tablet_pad;
const struct_wlr_tablet_pad_v2_grab = ffi_.struct_wlr_tablet_pad_v2_grab;
const struct_wlr_tablet_tool = cc_.struct_wlr_tablet_tool;
const struct_wlr_tablet_tool_v2_grab = ffi_.struct_wlr_tablet_tool_v2_grab;
const struct_wlr_tablet_v2_tablet = cc_.struct_wlr_tablet_v2_tablet;
const struct_wlr_tablet_v2_tablet_pad = cc_.struct_wlr_tablet_v2_tablet_pad;
const struct_wlr_tablet_v2_tablet_tool = cc_.struct_wlr_tablet_v2_tablet_tool;
const struct_xkb_rule_names = cc_.struct_xkb_rule_names;
const wlr_device = ffi_.wlr_device;
const wlr_tablet = ffi_.wlr_tablet;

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

pub export var stub_list_insert_calls: c_int = 0;

pub export var stub_list_remove_calls: c_int = 0;

pub export var stub_list_init_calls: c_int = 0;

pub export fn wl_list_init(arg_l: [*c]struct_wl_list) void {
    var l = arg_l;
    _ = &l;
    l.*.next = l;
    l.*.prev = l;
    stub_list_init_calls += 1;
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

pub export var stub_device_group: ?*struct_libinput_device_group = @ptrFromInt(@as(usize, @intCast(@as(c_int, 24576))));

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

pub export fn libinput_device_get_device_group(arg_d: ?*struct_libinput_device) ?*struct_libinput_device_group {
    var d = arg_d;
    _ = &d;
    _ = &d;
    return stub_device_group;
}

pub export var stub_send_modes: u32 = 0;

pub export var stub_set_mode_calls: c_int = 0;

pub export var stub_set_mode_value: u32 = 0;

pub export fn libinput_device_config_send_events_get_modes(arg_d: ?*struct_libinput_device) u32 {
    var d = arg_d;
    _ = &d;
    _ = &d;
    return stub_send_modes;
}

pub export fn libinput_device_config_send_events_set_mode(arg_d: ?*struct_libinput_device, arg_m: enum_libinput_config_send_events_mode) enum_libinput_config_status {
    var d = arg_d;
    _ = &d;
    var m = arg_m;
    _ = &m;
    _ = &d;
    stub_set_mode_calls += 1;
    stub_set_mode_value = m;
    return LIBINPUT_CONFIG_STATUS_SUCCESS;
}

pub export var stub_wlr_tablet: struct_wlr_tablet = @import("std").mem.zeroes(struct_wlr_tablet);

pub export var stub_wlr_pad: struct_wlr_tablet_pad = @import("std").mem.zeroes(struct_wlr_tablet_pad);

pub export var stub_wlr_tool: struct_wlr_tablet_tool = @import("std").mem.zeroes(struct_wlr_tablet_tool);

pub export var stub_tablet_v2: struct_wlr_tablet_v2_tablet = struct_wlr_tablet_v2_tablet{
    .link = @import("std").mem.zeroes(struct_wl_list),
    .wlr_tablet = &stub_wlr_tablet,
    .wlr_device = null,
    .clients = @import("std").mem.zeroes(struct_wl_list),
    .current_client = null,
    .WLR_PRIVATE = @import("std").mem.zeroes(@TypeOf(@as(struct_wlr_tablet_v2_tablet, undefined).WLR_PRIVATE)),
};

pub export var stub_tablet_pad_v2: struct_wlr_tablet_v2_tablet_pad = struct_wlr_tablet_v2_tablet_pad{
    .link = @import("std").mem.zeroes(struct_wl_list),
    .wlr_pad = &stub_wlr_pad,
    .wlr_device = null,
    .clients = @import("std").mem.zeroes(struct_wl_list),
    .group_count = 0,
    .groups = null,
    .current_client = null,
    .grab = null,
    .default_grab = @import("std").mem.zeroes(struct_wlr_tablet_pad_v2_grab),
    .events = @import("std").mem.zeroes(@TypeOf(@as(struct_wlr_tablet_v2_tablet_pad, undefined).events)),
    .WLR_PRIVATE = @import("std").mem.zeroes(@TypeOf(@as(struct_wlr_tablet_v2_tablet_pad, undefined).WLR_PRIVATE)),
};

pub export var stub_tool_v2: struct_wlr_tablet_v2_tablet_tool = struct_wlr_tablet_v2_tablet_tool{
    .link = @import("std").mem.zeroes(struct_wl_list),
    .wlr_tool = &stub_wlr_tool,
    .clients = @import("std").mem.zeroes(struct_wl_list),
    .current_client = null,
    .focused_surface = null,
    .grab = null,
    .default_grab = @import("std").mem.zeroes(struct_wlr_tablet_tool_v2_grab),
    .proximity_serial = 0,
    .is_down = false,
    .down_serial = 0,
    .num_buttons = 0,
    .pressed_buttons = @import("std").mem.zeroes([16]u32),
    .pressed_serials = @import("std").mem.zeroes([16]u32),
    .events = @import("std").mem.zeroes(@TypeOf(@as(struct_wlr_tablet_v2_tablet_tool, undefined).events)),
    .WLR_PRIVATE = @import("std").mem.zeroes(@TypeOf(@as(struct_wlr_tablet_v2_tablet_tool, undefined).WLR_PRIVATE)),
};

pub export var stub_created_tablet: [*c]struct_wlr_tablet_v2_tablet = &stub_tablet_v2;

pub export var stub_created_pad: [*c]struct_wlr_tablet_v2_tablet_pad = &stub_tablet_pad_v2;

pub export var stub_created_tool: [*c]struct_wlr_tablet_v2_tablet_tool = &stub_tool_v2;

pub export var stub_tablet_create_calls: c_int = 0;

pub export var stub_pad_create_calls: c_int = 0;

pub export var stub_tool_create_calls: c_int = 0;

pub export fn wlr_tablet_create(arg_m: [*c]struct_wlr_tablet_manager_v2, arg_s: [*c]struct_wlr_seat, arg_d: [*c]struct_wlr_input_device) [*c]struct_wlr_tablet_v2_tablet {
    var m = arg_m;
    _ = &m;
    var s = arg_s;
    _ = &s;
    var d = arg_d;
    _ = &d;
    _ = &m;
    _ = &s;
    _ = &d;
    stub_tablet_create_calls += 1;
    return stub_created_tablet;
}

pub export fn wlr_tablet_pad_create(arg_m: [*c]struct_wlr_tablet_manager_v2, arg_s: [*c]struct_wlr_seat, arg_d: [*c]struct_wlr_input_device) [*c]struct_wlr_tablet_v2_tablet_pad {
    var m = arg_m;
    _ = &m;
    var s = arg_s;
    _ = &s;
    var d = arg_d;
    _ = &d;
    _ = &m;
    _ = &s;
    _ = &d;
    stub_pad_create_calls += 1;
    return stub_created_pad;
}

pub export fn wlr_tablet_tool_create(arg_m: [*c]struct_wlr_tablet_manager_v2, arg_s: [*c]struct_wlr_seat, arg_t: [*c]struct_wlr_tablet_tool) [*c]struct_wlr_tablet_v2_tablet_tool {
    var m = arg_m;
    _ = &m;
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    _ = &m;
    _ = &s;
    _ = &t;
    stub_tool_create_calls += 1;
    return stub_created_tool;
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

pub export var stub_move_calls: c_int = 0;

pub export var stub_move_dx: f64 = @floatFromInt(@as(c_int, 0));

pub export var stub_move_dy: f64 = @floatFromInt(@as(c_int, 0));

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
    stub_move_dx = dx;
    stub_move_dy = dy;
}

pub export var stub_warp_calls: c_int = 0;

pub export var stub_warp_x: f64 = @floatFromInt(@as(c_int, 0));

pub export var stub_warp_y: f64 = @floatFromInt(@as(c_int, 0));

pub export fn wlr_cursor_warp_absolute(arg_c: [*c]struct_wlr_cursor, arg_d: [*c]struct_wlr_input_device, arg_x: f64, arg_y: f64) void {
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
    stub_warp_calls += 1;
    stub_warp_x = x;
    stub_warp_y = y;
}

pub export var stub_set_surface_calls: c_int = 0;

pub export var stub_set_surface: [*c]struct_wlr_surface = null;

pub export var stub_set_surface_hx: i32 = 0;

pub export var stub_set_surface_hy: i32 = 0;

pub export fn wlr_cursor_set_surface(arg_c: [*c]struct_wlr_cursor, arg_s: [*c]struct_wlr_surface, arg_hx: i32, arg_hy: i32) void {
    var c = arg_c;
    _ = &c;
    var s = arg_s;
    _ = &s;
    var hx = arg_hx;
    _ = &hx;
    var hy = arg_hy;
    _ = &hy;
    _ = &c;
    stub_set_surface_calls += 1;
    stub_set_surface = s;
    stub_set_surface_hx = hx;
    stub_set_surface_hy = hy;
}

pub export var stub_map_output_calls: c_int = 0;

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
    stub_map_output_calls += 1;
}

pub export var stub_wl_client: ?*struct_wl_client = @ptrFromInt(@as(usize, @intCast(@as(c_int, 28672))));

pub export var stub_seat_client: [*c]struct_wlr_seat_client = @ptrFromInt(@as(usize, @intCast(@as(c_int, 32768))));

pub export fn wl_resource_get_client(arg_r: [*c]struct_wl_resource) ?*struct_wl_client {
    var r = arg_r;
    _ = &r;
    _ = &r;
    return stub_wl_client;
}

pub export fn wlr_seat_client_for_wl_client(arg_s: [*c]struct_wlr_seat, arg_c: ?*struct_wl_client) [*c]struct_wlr_seat_client {
    var s = arg_s;
    _ = &s;
    var c = arg_c;
    _ = &c;
    _ = &s;
    _ = &c;
    return stub_seat_client;
}

pub export var stub_motion_calls: c_int = 0;

pub export fn pointer_process_motion(arg_t: u32, arg_d: [*c]struct_wlr_input_device, arg_dx: f64, arg_dy: f64, arg_ux: f64, arg_uy: f64) void {
    var t = arg_t;
    _ = &t;
    var d = arg_d;
    _ = &d;
    var dx = arg_dx;
    _ = &dx;
    var dy = arg_dy;
    _ = &dy;
    var ux = arg_ux;
    _ = &ux;
    var uy = arg_uy;
    _ = &uy;
    _ = &t;
    _ = &d;
    _ = &dx;
    _ = &dy;
    _ = &ux;
    _ = &uy;
    stub_motion_calls += 1;
}

pub export var stub_press_handled: bool = false;

pub export var stub_press_event: struct_wlr_pointer_button_event = @import("std").mem.zeroes(struct_wlr_pointer_button_event);

pub export fn pointer_process_button_press(arg_e: [*c]struct_wlr_pointer_button_event) bool {
    var e = arg_e;
    _ = &e;
    stub_press_event = e.*;
    return stub_press_handled;
}

pub export var stub_cursor_activity_calls: c_int = 0;

pub export fn pointer_cursor_activity() void {
    stub_cursor_activity_calls += 1;
}

pub export var stub_monitor: [*c]struct_Monitor = null;

pub export fn monitor_at_point(arg_x: f64, arg_y: f64) [*c]Monitor {
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = &x;
    _ = &y;
    return stub_monitor;
}

pub export var stub_selected_calls: c_int = 0;

pub export var stub_selected_monitor_arg: [*c]Monitor = null;

pub export fn set_selected_monitor(arg_m: [*c]Monitor) void {
    var m = arg_m;
    _ = &m;
    stub_selected_calls += 1;
    stub_selected_monitor_arg = m;
}

pub export var stub_printstatus_calls: c_int = 0;

pub export fn printstatus(arg_t: enum_ipc_watch_type) void {
    var t = arg_t;
    _ = &t;
    _ = &t;
    stub_printstatus_calls += 1;
}

pub export var stub_node_surface: [*c]struct_wlr_surface = null;

pub export var stub_node_client: [*c]Client = null;

pub export var stub_node_x: f64 = @floatFromInt(@as(c_int, 0));

pub export var stub_node_y: f64 = @floatFromInt(@as(c_int, 0));

pub export fn node_at_point(arg_x: f64, arg_y: f64, arg_ps: [*c][*c]struct_wlr_surface, arg_pc: [*c][*c]Client, arg_pl: [*c][*c]LayerSurface, arg_bar: [*c][*c]AcwmBarDecoration, arg_nx: [*c]f64, arg_ny: [*c]f64) void {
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
    _ = &bar;
    if (ps != null) {
        ps.* = stub_node_surface;
    }
    if (pc != null) {
        pc.* = stub_node_client;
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

pub export var stub_toplevel_layer: [*c]LayerSurface = null;

pub export fn toplevel_from_wlr_surface(arg_s: [*c]struct_wlr_surface, arg_pc: [*c][*c]Client, arg_pl: [*c][*c]LayerSurface) i32 {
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
        pl.* = stub_toplevel_layer;
    }
    return stub_toplevel_result;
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

pub export var stub_unmanaged: i32 = 0;

pub export var stub_is_x11: i32 = 0;

pub export fn client_is_unmanaged(arg_c: [*c]Client) i32 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_unmanaged;
}

pub export fn client_is_x11(arg_c: [*c]Client) i32 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_is_x11;
}

pub export var stub_accepts_tablet: bool = false;

pub export fn wlr_surface_accepts_tablet_v2(arg_s: [*c]struct_wlr_surface, arg_t: [*c]struct_wlr_tablet_v2_tablet) bool {
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    _ = &s;
    _ = &t;
    return stub_accepts_tablet;
}

pub export var stub_rule: [*c]ConfigDeviceRule = null;

pub export fn find_device_rule(arg_d: [*c]struct_wlr_input_device) [*c]ConfigDeviceRule {
    var d = arg_d;
    _ = &d;
    _ = &d;
    return stub_rule;
}

pub export var stub_target_monitor: [*c]struct_Monitor = null;

pub export fn device_target_monitor(arg_d: [*c]struct_wlr_input_device) [*c]Monitor {
    var d = arg_d;
    _ = &d;
    _ = &d;
    return stub_target_monitor;
}

pub export var stub_error_calls: c_int = 0;

pub export var stub_activity_calls: c_int = 0;

pub export fn acwm_notify_activity(arg_s: [*c]struct_wlr_seat) void {
    var s = arg_s;
    _ = &s;
    _ = &s;
    stub_activity_calls += 1;
}

pub export var stub_prox_in_calls: c_int = 0;

pub export var stub_prox_out_calls: c_int = 0;

pub export fn wlr_tablet_v2_tablet_tool_notify_proximity_in(arg_t: [*c]struct_wlr_tablet_v2_tablet_tool, arg_tab: [*c]struct_wlr_tablet_v2_tablet, arg_s: [*c]struct_wlr_surface) void {
    var t = arg_t;
    _ = &t;
    var tab = arg_tab;
    _ = &tab;
    var s = arg_s;
    _ = &s;
    _ = &t;
    _ = &tab;
    _ = &s;
    stub_prox_in_calls += 1;
}

pub export fn wlr_tablet_v2_tablet_tool_notify_proximity_out(arg_t: [*c]struct_wlr_tablet_v2_tablet_tool) void {
    var t = arg_t;
    _ = &t;
    _ = &t;
    stub_prox_out_calls += 1;
}

pub export var stub_tool_motion_calls: c_int = 0;

pub export var stub_tool_motion_x: f64 = @floatFromInt(@as(c_int, 0));

pub export var stub_tool_motion_y: f64 = @floatFromInt(@as(c_int, 0));

pub export fn wlr_tablet_v2_tablet_tool_notify_motion(arg_t: [*c]struct_wlr_tablet_v2_tablet_tool, arg_x: f64, arg_y: f64) void {
    var t = arg_t;
    _ = &t;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = &t;
    stub_tool_motion_calls += 1;
    stub_tool_motion_x = x;
    stub_tool_motion_y = y;
}

pub export var stub_pressure_calls: c_int = 0;

pub export var stub_pressure: f64 = @floatFromInt(@as(c_int, 0));

pub export fn wlr_tablet_v2_tablet_tool_notify_pressure(arg_t: [*c]struct_wlr_tablet_v2_tablet_tool, arg_p: f64) void {
    var t = arg_t;
    _ = &t;
    var p = arg_p;
    _ = &p;
    _ = &t;
    stub_pressure_calls += 1;
    stub_pressure = p;
}

pub export var stub_distance_calls: c_int = 0;

pub export var stub_distance: f64 = @floatFromInt(@as(c_int, 0));

pub export fn wlr_tablet_v2_tablet_tool_notify_distance(arg_t: [*c]struct_wlr_tablet_v2_tablet_tool, arg_d: f64) void {
    var t = arg_t;
    _ = &t;
    var d = arg_d;
    _ = &d;
    _ = &t;
    stub_distance_calls += 1;
    stub_distance = d;
}

pub export var stub_tilt_calls: c_int = 0;

pub export var stub_tilt_x: f64 = @floatFromInt(@as(c_int, 0));

pub export var stub_tilt_y: f64 = @floatFromInt(@as(c_int, 0));

pub export fn wlr_tablet_v2_tablet_tool_notify_tilt(arg_t: [*c]struct_wlr_tablet_v2_tablet_tool, arg_x: f64, arg_y: f64) void {
    var t = arg_t;
    _ = &t;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = &t;
    stub_tilt_calls += 1;
    stub_tilt_x = x;
    stub_tilt_y = y;
}

pub export var stub_rotation_calls: c_int = 0;

pub export var stub_rotation: f64 = @floatFromInt(@as(c_int, 0));

pub export fn wlr_tablet_v2_tablet_tool_notify_rotation(arg_t: [*c]struct_wlr_tablet_v2_tablet_tool, arg_d: f64) void {
    var t = arg_t;
    _ = &t;
    var d = arg_d;
    _ = &d;
    _ = &t;
    stub_rotation_calls += 1;
    stub_rotation = d;
}

pub export var stub_slider_calls: c_int = 0;

pub export var stub_slider: f64 = @floatFromInt(@as(c_int, 0));

pub export fn wlr_tablet_v2_tablet_tool_notify_slider(arg_t: [*c]struct_wlr_tablet_v2_tablet_tool, arg_p: f64) void {
    var t = arg_t;
    _ = &t;
    var p = arg_p;
    _ = &p;
    _ = &t;
    stub_slider_calls += 1;
    stub_slider = p;
}

pub export var stub_wheel_calls: c_int = 0;

pub export var stub_wheel: f64 = @floatFromInt(@as(c_int, 0));

pub export fn wlr_tablet_v2_tablet_tool_notify_wheel(arg_t: [*c]struct_wlr_tablet_v2_tablet_tool, arg_d: f64, arg_clicks: i32) void {
    var t = arg_t;
    _ = &t;
    var d = arg_d;
    _ = &d;
    var clicks = arg_clicks;
    _ = &clicks;
    _ = &t;
    _ = &clicks;
    stub_wheel_calls += 1;
    stub_wheel = d;
}

pub export var stub_tool_button_calls: c_int = 0;

pub export var stub_tool_button: u32 = 0;

pub export fn wlr_tablet_v2_tablet_tool_notify_button(arg_t: [*c]struct_wlr_tablet_v2_tablet_tool, arg_b: u32, arg_s: enum_zwp_tablet_pad_v2_button_state) void {
    var t = arg_t;
    _ = &t;
    var b = arg_b;
    _ = &b;
    var s = arg_s;
    _ = &s;
    _ = &t;
    _ = &s;
    stub_tool_button_calls += 1;
    stub_tool_button = b;
}

pub export var stub_down_calls: c_int = 0;

pub export var stub_up_calls: c_int = 0;

pub export fn wlr_tablet_v2_tablet_tool_notify_down(arg_t: [*c]struct_wlr_tablet_v2_tablet_tool) void {
    var t = arg_t;
    _ = &t;
    _ = &t;
    stub_down_calls += 1;
}

pub export fn wlr_tablet_v2_tablet_tool_notify_up(arg_t: [*c]struct_wlr_tablet_v2_tablet_tool) void {
    var t = arg_t;
    _ = &t;
    _ = &t;
    stub_up_calls += 1;
}

pub export var stub_pad_enter_calls: c_int = 0;

pub export var stub_pad_leave_calls: c_int = 0;

pub export fn wlr_tablet_v2_tablet_pad_notify_enter(arg_p: [*c]struct_wlr_tablet_v2_tablet_pad, arg_t: [*c]struct_wlr_tablet_v2_tablet, arg_s: [*c]struct_wlr_surface) u32 {
    var p = arg_p;
    _ = &p;
    var t = arg_t;
    _ = &t;
    var s = arg_s;
    _ = &s;
    _ = &p;
    _ = &t;
    _ = &s;
    stub_pad_enter_calls += 1;
    return 1;
}

pub export fn wlr_tablet_v2_tablet_pad_notify_leave(arg_p: [*c]struct_wlr_tablet_v2_tablet_pad, arg_s: [*c]struct_wlr_surface) u32 {
    var p = arg_p;
    _ = &p;
    var s = arg_s;
    _ = &s;
    _ = &p;
    _ = &s;
    stub_pad_leave_calls += 1;
    return 1;
}

pub export var stub_grab_calls: c_int = 0;

pub export fn wlr_tablet_tool_v2_start_implicit_grab(arg_t: [*c]struct_wlr_tablet_v2_tablet_tool) void {
    var t = arg_t;
    _ = &t;
    _ = &t;
    stub_grab_calls += 1;
}

pub export var stub_seat_button_calls: c_int = 0;

pub export fn wlr_seat_pointer_notify_button(arg_s: [*c]struct_wlr_seat, arg_t: u32, arg_b: u32, arg_st: enum_wl_pointer_button_state) u32 {
    var s = arg_s;
    _ = &s;
    var t = arg_t;
    _ = &t;
    var b = arg_b;
    _ = &b;
    var st = arg_st;
    _ = &st;
    _ = &s;
    _ = &t;
    _ = &b;
    _ = &st;
    stub_seat_button_calls += 1;
    return 1;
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
