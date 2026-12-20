const std = @import("std");
const cc_ = @import("cc");
const ffi_ = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const Arg = cc_.Arg;
const Config = cc_.Config;
const DecorateDrawData = cc_.DecorateDrawData;
const KeyMode = cc_.KeyMode;
const Monitor = cc_.Monitor;
const enum_ipc_watch_type = cc_.enum_ipc_watch_type;
const pid_t = cc_.pid_t;
const sigset_t = cc_.sigset_t;
const strdup = cc_.strdup;
const struct_AcwmServer = cc_.struct_AcwmServer;
const struct_blur_data = cc_.struct_blur_data;
const struct_rlimit = cc_.struct_rlimit;
const struct_sigaction = cc_.struct_sigaction;
const struct_wl_display = cc_.struct_wl_display;
const struct_wl_list = cc_.struct_wl_list;
const struct_wl_listener = cc_.struct_wl_listener;
const struct_wl_signal = cc_.struct_wl_signal;
const struct_wlr_backend = cc_.struct_wlr_backend;
const struct_wlr_box = cc_.struct_wlr_box;
const struct_wlr_cursor = cc_.struct_wlr_cursor;
const struct_wlr_input_device = cc_.struct_wlr_input_device;
const struct_wlr_scene_node = cc_.struct_wlr_scene_node;
const struct_wlr_scene_tree = cc_.struct_wlr_scene_tree;
const struct_wlr_xcursor_manager = cc_.struct_wlr_xcursor_manager;
const struct_wlr_xwayland = cc_.struct_wlr_xwayland;
const struct_xkb_rule_names = cc_.struct_xkb_rule_names;

const struct_acwm_input_method_relay_14 = cc_.struct_acwm_input_method_relay;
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

pub export var stub_list_remove_calls: c_int = 0;

pub export fn wl_list_remove(arg_e: [*c]struct_wl_list) void {
    var e = arg_e;
    _ = &e;
    _ = &e;
    stub_list_remove_calls += 1;
}

pub export var stub_quit_calls: c_int = 0;

pub export fn quit(arg_a: [*c]const Arg) i32 {
    var a = arg_a;
    _ = &a;
    _ = &a;
    stub_quit_calls += 1;
    return 0;
}

pub export var stub_die_calls: c_int = 0;

pub export var stub_setup_calls: c_int = 0;

pub export var stub_config_ok: c_int = 1;

pub export fn setup() void {
    stub_setup_calls += 1;
}

pub export fn parse_config() bool {
    return stub_config_ok != @as(c_int, 0);
}

pub export var stub_env_display_calls: c_int = 0;

pub export var stub_run_exec_calls: c_int = 0;

pub export var stub_run_exec_once_calls: c_int = 0;

pub export fn set_env_display() void {
    stub_env_display_calls += 1;
}

pub export fn run_exec() void {
    stub_run_exec_calls += 1;
}

pub export fn run_exec_once() void {
    stub_run_exec_once_calls += 1;
}

pub export var stub_nonblock_calls: c_int = 0;

pub export fn fd_set_nonblock(arg_fd: i32) i32 {
    var fd = arg_fd;
    _ = &fd;
    _ = &fd;
    stub_nonblock_calls += 1;
    return 0;
}

pub export var stub_join_result: [*c]u8 = null;

pub export fn join_strings(arg_strings: [*c][*c]u8, arg_sep: [*c]const u8) [*c]u8 {
    var strings = arg_strings;
    _ = &strings;
    var sep = arg_sep;
    _ = &sep;
    _ = &strings;
    _ = &sep;
    return strdup("DISPLAY WAYLAND_DISPLAY");
}

pub export fn join_strings_with_suffix(arg_strings: [*c][*c]u8, arg_suffix: [*c]const u8, arg_sep: [*c]const u8) [*c]u8 {
    var strings = arg_strings;
    _ = &strings;
    var suffix = arg_suffix;
    _ = &suffix;
    var sep = arg_sep;
    _ = &sep;
    _ = &strings;
    _ = &suffix;
    _ = &sep;
    return strdup("DISPLAY= WAYLAND_DISPLAY=");
}

pub export var stub_spawn_calls: c_int = 0;

pub export var stub_spawn_shell_calls: c_int = 0;

pub export fn spawn(arg_a: [*c]const Arg) i32 {
    var a = arg_a;
    _ = &a;
    _ = &a;
    stub_spawn_calls += 1;
    return 0;
}

pub export fn spawn_shell(arg_a: [*c]const Arg) i32 {
    var a = arg_a;
    _ = &a;
    _ = &a;
    stub_spawn_shell_calls += 1;
    return 0;
}

pub export var stub_printstatus_calls: c_int = 0;

pub export fn printstatus(arg_t: enum_ipc_watch_type) void {
    var t = arg_t;
    _ = &t;
    _ = &t;
    stub_printstatus_calls += 1;
}

pub export var stub_select_calls: c_int = 0;

pub export fn set_selected_monitor(arg_m: [*c]Monitor) void {
    var m = arg_m;
    _ = &m;
    _ = &m;
    stub_select_calls += 1;
}

pub export var stub_monitor: [*c]Monitor = null;

pub export fn monitor_at_point(arg_x: f64, arg_y: f64) [*c]Monitor {
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = &x;
    _ = &y;
    return stub_monitor;
}

pub export var stub_pointer_activity_calls: c_int = 0;

pub export fn pointer_cursor_activity() void {
    stub_pointer_activity_calls += 1;
}

pub export var stub_bar_cleanup: c_int = 0;

pub export var stub_ipc_cleanup: c_int = 0;

pub export var stub_watch_destroy: c_int = 0;

pub export var stub_nag_destroy: c_int = 0;

pub export fn bar_cleanup() void {
    stub_bar_cleanup += 1;
}

pub export fn ipc_cleanup() void {
    stub_ipc_cleanup += 1;
}

pub export fn config_watcher_destroy() void {
    stub_watch_destroy += 1;
}

pub export fn config_error_nag_destroy() void {
    stub_nag_destroy += 1;
}

pub export var stub_keyboard_group_destroy: c_int = 0;

pub export fn keyboard_group_destroy(arg_l: [*c]struct_wl_listener, arg_d: ?*anyopaque) void {
    var l = arg_l;
    _ = &l;
    var d = arg_d;
    _ = &d;
    _ = &l;
    _ = &d;
    stub_keyboard_group_destroy += 1;
}

pub export var stub_relay_finish: c_int = 0;

pub export fn acwm_im_relay_finish(arg_r: ?*struct_acwm_input_method_relay_14) void {
    var r = arg_r;
    _ = &r;
    _ = &r;
    stub_relay_finish += 1;
}

pub export var stub_text_finish: c_int = 0;

pub export fn acwm_text_global_finish() void {
    stub_text_finish += 1;
}

pub export var stub_socket: [*c]u8 = @constCast("wayland-0");

pub export fn wl_display_add_socket_auto(arg_d: ?*struct_wl_display) [*c]const u8 {
    var d = arg_d;
    _ = &d;
    _ = &d;
    return stub_socket;
}

pub export var stub_display_run_calls: c_int = 0;

pub export var stub_destroy_clients_calls: c_int = 0;

pub export var stub_display_destroy_calls: c_int = 0;

pub export fn wl_display_run(arg_d: ?*struct_wl_display) void {
    var d = arg_d;
    _ = &d;
    _ = &d;
    stub_display_run_calls += 1;
}

pub export fn wl_display_destroy_clients(arg_d: ?*struct_wl_display) void {
    var d = arg_d;
    _ = &d;
    _ = &d;
    stub_destroy_clients_calls += 1;
}

pub export fn wl_display_destroy(arg_d: ?*struct_wl_display) void {
    var d = arg_d;
    _ = &d;
    _ = &d;
    stub_display_destroy_calls += 1;
}

pub export var stub_backend_start_calls: c_int = 0;

pub export var stub_backend_destroy_calls: c_int = 0;

pub export fn wlr_backend_start(arg_b: ?*struct_wlr_backend) bool {
    var b = arg_b;
    _ = &b;
    _ = &b;
    stub_backend_start_calls += 1;
    return true;
}

pub export fn wlr_backend_destroy(arg_b: ?*struct_wlr_backend) void {
    var b = arg_b;
    _ = &b;
    _ = &b;
    stub_backend_destroy_calls += 1;
}

pub export var stub_xcursor_destroy: c_int = 0;

pub export fn wlr_xcursor_manager_destroy(arg_m: ?*struct_wlr_xcursor_manager) void {
    var m = arg_m;
    _ = &m;
    _ = &m;
    stub_xcursor_destroy += 1;
}

pub export var stub_warp_calls: c_int = 0;

pub export var stub_set_xcursor_calls: c_int = 0;

pub export fn wlr_cursor_warp_closest(arg_c: ?*struct_wlr_cursor, arg_d: ?*struct_wlr_input_device, arg_x: f64, arg_y: f64) void {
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
    _ = &x;
    _ = &y;
    stub_warp_calls += 1;
}

pub export fn wlr_cursor_set_xcursor(arg_c: ?*struct_wlr_cursor, arg_m: ?*struct_wlr_xcursor_manager, arg_n: [*c]const u8) void {
    var c = arg_c;
    _ = &c;
    var m = arg_m;
    _ = &m;
    var n = arg_n;
    _ = &n;
    _ = &c;
    _ = &m;
    _ = &n;
    stub_set_xcursor_calls += 1;
}

pub export var stub_scene_destroy: c_int = 0;

pub export fn wlr_scene_node_destroy(arg_n: [*c]struct_wlr_scene_node) void {
    var n = arg_n;
    _ = &n;
    _ = &n;
    stub_scene_destroy += 1;
}

pub export var stub_xwayland_destroy: c_int = 0;

pub export fn wlr_xwayland_destroy(arg_x: ?*struct_wlr_xwayland) void {
    var x = arg_x;
    _ = &x;
    _ = &x;
    stub_xwayland_destroy += 1;
}

pub export var stub_getrlimit_calls: c_int = 0;

pub export var stub_setrlimit_calls: c_int = 0;

pub export fn getrlimit(arg_resource: c_int, arg_r: [*c]struct_rlimit) c_int {
    var resource = arg_resource;
    _ = &resource;
    var r = arg_r;
    _ = &r;
    _ = &resource;
    r.*.rlim_cur = 1024;
    r.*.rlim_max = 4096;
    stub_getrlimit_calls += 1;
    return 0;
}

pub export fn setrlimit(arg_resource: c_int, arg_r: [*c]const struct_rlimit) c_int {
    var resource = arg_resource;
    _ = &resource;
    var r = arg_r;
    _ = &r;
    _ = &resource;
    _ = &r;
    stub_setrlimit_calls += 1;
    return 0;
}

pub export var stub_sigaction_calls: c_int = 0;

pub export fn sigaction(arg_sig: c_int, arg_act: [*c]const struct_sigaction, arg_old: [*c]struct_sigaction) c_int {
    var sig = arg_sig;
    _ = &sig;
    var act = arg_act;
    _ = &act;
    var old = arg_old;
    _ = &old;
    _ = &sig;
    _ = &act;
    _ = &old;
    stub_sigaction_calls += 1;
    return 0;
}

pub export var stub_sigemptyset_calls: c_int = 0;

pub export fn sigemptyset(arg_s: [*c]sigset_t) c_int {
    var s = arg_s;
    _ = &s;
    _ = &s;
    stub_sigemptyset_calls += 1;
    return 0;
}

pub export var stub_sigprocmask_calls: c_int = 0;

pub export fn sigprocmask(arg_how: c_int, arg_s: [*c]const sigset_t, arg_o: [*c]sigset_t) c_int {
    var how = arg_how;
    _ = &how;
    var s = arg_s;
    _ = &s;
    var o = arg_o;
    _ = &o;
    _ = &how;
    _ = &s;
    _ = &o;
    stub_sigprocmask_calls += 1;
    return 0;
}

pub export var stub_atfork_calls: c_int = 0;

pub export fn pthread_atfork(arg_p: ?*const fn () callconv(.c) void, arg_pa: ?*const fn () callconv(.c) void, arg_c: ?*const fn () callconv(.c) void) c_int {
    var p = arg_p;
    _ = &p;
    var pa = arg_pa;
    _ = &pa;
    var c = arg_c;
    _ = &c;
    _ = &p;
    _ = &pa;
    _ = &c;
    stub_atfork_calls += 1;
    return 0;
}

pub export var stub_waitpid_result: pid_t = 0;

pub export fn waitpid(arg_p: pid_t, arg_s: [*c]c_int, arg_o: c_int) pid_t {
    var p = arg_p;
    _ = &p;
    var s = arg_s;
    _ = &s;
    var o = arg_o;
    _ = &o;
    _ = &p;
    _ = &s;
    _ = &o;
    return stub_waitpid_result;
}

pub export var stub_kill_calls: c_int = 0;

pub export fn kill(arg_p: pid_t, arg_s: c_int) c_int {
    var p = arg_p;
    _ = &p;
    var s = arg_s;
    _ = &s;
    _ = &p;
    _ = &s;
    stub_kill_calls += 1;
    return 0;
}

pub export var stub_pipe_calls: c_int = 0;

pub export fn pipe(arg_fds: [*c]c_int) c_int {
    var fds = arg_fds;
    _ = &fds;
    fds[@as(c_int, 0)] = 3;
    fds[@as(c_int, 1)] = 4;
    stub_pipe_calls += 1;
    return 0;
}

pub export var stub_fork_result: pid_t = 5;

pub export fn fork() pid_t {
    return stub_fork_result;
}

pub export fn setsid() pid_t {
    return 1;
}

pub export var stub_dup2_calls: c_int = 0;

pub export var stub_close_calls: c_int = 0;

pub export var stub_execl_calls: c_int = 0;

pub export var stub_write_calls: c_int = 0;

pub export fn dup2(arg_a: c_int, arg_b: c_int) c_int {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    _ = &a;
    _ = &b;
    stub_dup2_calls += 1;
    return 0;
}

pub export fn close(arg_f: c_int) c_int {
    var f = arg_f;
    _ = &f;
    _ = &f;
    stub_close_calls += 1;
    return 0;
}

pub export fn write(arg_f: c_int, arg_b: ?*const anyopaque, arg_n: usize) isize {
    var f = arg_f;
    _ = &f;
    var b = arg_b;
    _ = &b;
    var n = arg_n;
    _ = &n;
    _ = &f;
    _ = &b;
    _ = &n;
    stub_write_calls += 1;
    return 1;
}

pub export var stub_dbus: [*c]const u8 = null;

pub export fn getenv(arg_n: [*c]const u8) [*c]u8 {
    var n = arg_n;
    _ = &n;
    _ = &n;
    return @ptrCast(@alignCast(@constCast(stub_dbus)));
}

pub export var stub_setenv_calls: c_int = 0;

pub export fn setenv(arg_n: [*c]const u8, arg_v: [*c]const u8, arg_o: c_int) c_int {
    var n = arg_n;
    _ = &n;
    var v = arg_v;
    _ = &v;
    var o = arg_o;
    _ = &o;
    _ = &n;
    _ = &v;
    _ = &o;
    stub_setenv_calls += 1;
    return 0;
}

pub export var stub_printf_calls: c_int = 0;

pub export var stub_optarg: [*c]u8 = null;

pub export var optarg: [*c]u8 = null;

pub export var optind: c_int = 1;

pub export var stub_getopt_calls: c_int = 0;

pub export var stub_getopt_ret: c_int = -@as(c_int, 1);

pub export fn getopt(arg_argc: c_int, arg_argv: [*c][*c]u8, arg_opts: [*c]const u8) c_int {
    var argc = arg_argc;
    _ = &argc;
    var argv = arg_argv;
    _ = &argv;
    var opts = arg_opts;
    _ = &opts;
    _ = &argc;
    _ = &argv;
    _ = &opts;
    stub_getopt_calls += 1;
    var ret: c_int = stub_getopt_ret;
    _ = &ret;
    stub_getopt_ret = -@as(c_int, 1);
    if (ret != -@as(c_int, 1)) {
        optarg = stub_optarg;
    }
    return ret;
}

pub export var stub_exit_success: c_int = 0;

pub export var stub_exit_failure: c_int = 1;

pub export var acwm_error_calls: c_int = 0;

export fn stub_acwm_error_impl(log: bool, verbosity: c_uint, file: [*c]const u8, line: c_int, fmt: [*c]const u8, message: [*c]const u8) callconv(.c) void {
    _ = log;
    _ = verbosity;
    _ = file;
    _ = line;
    _ = fmt;
    acwm_error_calls += 1;
    _ = message;
}

export fn stub_die(fmt: [*c]const u8, message: [*c]const u8) callconv(.c) noreturn {
    _ = fmt;
    _ = message;
    stub_die_calls += 1;
    std.process.exit(1);
}

export fn stub_printf(fmt: [*c]const u8, message: [*c]const u8) callconv(.c) c_int {
    _ = fmt;
    _ = message;
    stub_printf_calls += 1;
    return 0;
}

export fn stub_execl(path: [*c]const u8, arg0: [*c]const u8) callconv(.c) c_int {
    _ = path;
    _ = arg0;
    stub_execl_calls += 1;
    return 0;
}

pub export fn clipboard_cleanup() void {}
