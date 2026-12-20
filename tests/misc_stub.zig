const std = @import("std");
const cc_ = @import("cc");
const ffi_ = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const AcwmSceneNode = cc_.AcwmSceneNode;
const Client = cc_.Client;
const Config = cc_.Config;
const DecorateDrawData = cc_.DecorateDrawData;
const KeyMode = cc_.KeyMode;
const LayerSurface = cc_.LayerSurface;
const Monitor = cc_.Monitor;
const calloc = cc_.calloc;
const enum_wlr_xdg_toplevel_decoration_v1_mode = ffi_.enum_wlr_xdg_toplevel_decoration_v1_mode;
const link = cc_.link;
const pixman_bool_t = ffi_.pixman_bool_t;
const pixman_region32_t = cc_.pixman_region32_t;
const struct_AcwmServer = cc_.struct_AcwmServer;
const struct_blur_data = cc_.struct_blur_data;
const struct_wl_client = cc_.struct_wl_client;
const struct_wl_display = cc_.struct_wl_display;
const struct_wl_event_loop = cc_.struct_wl_event_loop;
const struct_wl_global = cc_.struct_wl_global;
const struct_wl_interface = cc_.struct_wl_interface;
const struct_wl_list = cc_.struct_wl_list;
const struct_wl_listener = cc_.struct_wl_listener;
const struct_wl_signal = cc_.struct_wl_signal;
const struct_wlr_allocator = ffi_.struct_wlr_allocator;
const struct_wlr_box = cc_.struct_wlr_box;
const struct_wlr_data_source = cc_.struct_wlr_data_source;
const struct_wlr_drm_format = cc_.struct_wlr_drm_format;
const struct_wlr_drm_format_set = cc_.struct_wlr_drm_format_set;
const struct_wlr_drm_lease_request_v1 = cc_.struct_wlr_drm_lease_request_v1;
const struct_wlr_drm_lease_v1 = cc_.struct_wlr_drm_lease_v1;
const struct_wlr_ext_foreign_toplevel_image_capture_source_manager_v1_request = cc_.struct_wlr_ext_foreign_toplevel_image_capture_source_manager_v1_request;
const struct_wlr_ext_image_capture_source_v1 = cc_.struct_wlr_ext_image_capture_source_v1;
const struct_wlr_idle_notifier_v1 = cc_.struct_wlr_idle_notifier_v1;
const struct_wlr_input_device = cc_.struct_wlr_input_device;
const struct_wlr_keyboard = cc_.struct_wlr_keyboard;
const struct_wlr_keyboard_modifiers = cc_.struct_wlr_keyboard_modifiers;
const struct_wlr_output = cc_.struct_wlr_output;
const struct_wlr_primary_selection_source = cc_.struct_wlr_primary_selection_source;
const struct_wlr_renderer = cc_.struct_wlr_renderer;
const struct_wlr_scene_buffer = cc_.struct_wlr_scene_buffer;
const struct_wlr_scene_node = cc_.struct_wlr_scene_node;
const struct_wlr_scene_surface = cc_.struct_wlr_scene_surface;
const struct_wlr_scene_tree = cc_.struct_wlr_scene_tree;
const struct_wlr_seat = cc_.struct_wlr_seat;
const struct_wlr_session_lock_surface_v1 = cc_.struct_wlr_session_lock_surface_v1;
const struct_wlr_session_lock_v1 = cc_.struct_wlr_session_lock_v1;
const struct_wlr_surface = cc_.struct_wlr_surface;
const struct_wlr_xdg_toplevel_decoration_v1 = cc_.struct_wlr_xdg_toplevel_decoration_v1;
const struct_xkb_rule_names = cc_.struct_xkb_rule_names;
const wl_notify_func_t = ffi_.wl_notify_func_t;
const xkb_led_index_t = ffi_.xkb_led_index_t;
const xkb_mod_index_t = ffi_.xkb_mod_index_t;
const xkb_state = ffi_.xkb_state;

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

pub export fn ecalloc(arg_nmemb: usize, arg_size: usize) ?*anyopaque {
    var nmemb = arg_nmemb;
    _ = &nmemb;
    var size = arg_size;
    _ = &size;
    return calloc(nmemb, size);
}

pub export var stub_list_insert_calls: c_int = 0;

pub export var stub_list_remove_calls: c_int = 0;

pub export var stub_last_listener: [*c]struct_wl_listener = null;

pub export var stub_client_listener: [*c]struct_wl_listener = null;

pub export var stub_added_destroy_listener: [*c]struct_wl_listener = null;

pub export var stub_emit_calls: c_int = 0;

pub export var stub_region_empty: c_int = 0;

pub export fn wl_list_insert(arg_list: [*c]struct_wl_list, arg_elm: [*c]struct_wl_list) void {
    var list = arg_list;
    _ = &list;
    var elm = arg_elm;
    _ = &elm;
    _ = &list;
    elm.*.next = elm;
    elm.*.prev = elm;
    stub_list_insert_calls += 1;
    stub_last_listener = @ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(elm))) - @intFromPtr(&@as(*allowzero struct_wl_listener, @ptrFromInt(0)).link)));
}

pub export fn wl_list_remove(arg_elm: [*c]struct_wl_list) void {
    var elm = arg_elm;
    _ = &elm;
    elm.*.next = elm;
    elm.*.prev = elm;
    stub_list_remove_calls += 1;
}

pub export fn wl_signal_emit_mutable(arg_signal_1: [*c]struct_wl_signal, arg_data: ?*anyopaque) void {
    var signal_1 = arg_signal_1;
    _ = &signal_1;
    var data = arg_data;
    _ = &data;
    _ = &signal_1;
    _ = &data;
    stub_emit_calls += 1;
}

pub export var stub_scene_node_at: [*c]struct_wlr_scene_node = null;

pub export var stub_scene_data: [*c]AcwmSceneNode = null;

pub export var stub_monitor_at: [*c]Monitor = null;

pub export var stub_nx: f64 = @floatFromInt(@as(c_int, 0));

pub export var stub_ny: f64 = @floatFromInt(@as(c_int, 0));

pub export fn acwm_scene_node_at(arg_node: [*c]struct_wlr_scene_node, arg_x: f64, arg_y: f64, arg_nx: [*c]f64, arg_ny: [*c]f64) [*c]struct_wlr_scene_node {
    var node = arg_node;
    _ = &node;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    var nx = arg_nx;
    _ = &nx;
    var ny = arg_ny;
    _ = &ny;
    _ = &node;
    _ = &x;
    _ = &y;
    if (nx != null) {
        nx.* = stub_nx;
    }
    if (ny != null) {
        ny.* = stub_ny;
    }
    return stub_scene_node_at;
}

pub export fn acwm_scene_node_find(arg_node: [*c]struct_wlr_scene_node) [*c]AcwmSceneNode {
    var node = arg_node;
    _ = &node;
    _ = &node;
    return stub_scene_data;
}

pub export fn monitor_at_point(arg_x: f64, arg_y: f64) [*c]Monitor {
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = &x;
    _ = &y;
    return stub_monitor_at;
}

pub export fn pixman_region32_not_empty(arg_region: [*c]const pixman_region32_t) pixman_bool_t {
    var region = arg_region;
    _ = &region;
    _ = &region;
    return @intFromBool(!(stub_region_empty != 0));
}

pub export var stub_client_focus_calls: c_int = 0;

pub export var stub_last_focus: [*c]Client = null;

pub export var stub_last_lift: i32 = -@as(c_int, 1);

pub export var stub_top_client: [*c]Client = null;

pub export var stub_client_notify_calls: c_int = 0;

pub export var stub_notify_surface: [*c]struct_wlr_surface = null;

pub export var stub_client_surface: [*c]struct_wlr_surface = null;

pub export var stub_toplevel_client: [*c]Client = null;

pub export var stub_reset_exclusive_calls: c_int = 0;

pub export var stub_pointer_motion_calls: c_int = 0;

pub export var stub_arrange_calls: c_int = 0;

pub export var stub_bar_update_lock_calls: c_int = 0;

pub export var stub_rearm_calls: c_int = 0;

pub export fn client_focus(arg_c: [*c]Client, arg_lift: i32) void {
    var c = arg_c;
    _ = &c;
    var lift = arg_lift;
    _ = &lift;
    stub_client_focus_calls += 1;
    stub_last_focus = c;
    stub_last_lift = lift;
}

pub export fn client_focus_top(arg_m: [*c]Monitor) [*c]Client {
    var m = arg_m;
    _ = &m;
    _ = &m;
    return stub_top_client;
}

pub export fn client_surface(arg_c: [*c]Client) [*c]struct_wlr_surface {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_client_surface;
}

pub export fn client_notify_enter(arg_s: [*c]struct_wlr_surface, arg_kb: [*c]struct_wlr_keyboard) void {
    var s = arg_s;
    _ = &s;
    var kb = arg_kb;
    _ = &kb;
    _ = &kb;
    stub_client_notify_calls += 1;
    stub_notify_surface = s;
}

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
        pl.* = null;
    }
    return @intFromBool(@as(?*anyopaque, @ptrCast(@alignCast(stub_toplevel_client))) != @as(?*anyopaque, null));
}

pub export fn reset_exclusive_layers_focus(arg_m: [*c]Monitor) void {
    var m = arg_m;
    _ = &m;
    _ = &m;
    stub_reset_exclusive_calls += 1;
}

pub export fn pointer_process_motion(arg_time_1: u32, arg_device: [*c]struct_wlr_input_device, arg_dx: f64, arg_dy: f64, arg_dx_unaccel: f64, arg_dy_unaccel: f64) void {
    var time_1 = arg_time_1;
    _ = &time_1;
    var device = arg_device;
    _ = &device;
    var dx = arg_dx;
    _ = &dx;
    var dy = arg_dy;
    _ = &dy;
    var dx_unaccel = arg_dx_unaccel;
    _ = &dx_unaccel;
    var dy_unaccel = arg_dy_unaccel;
    _ = &dy_unaccel;
    _ = &time_1;
    _ = &device;
    _ = &dx;
    _ = &dy;
    _ = &dx_unaccel;
    _ = &dy_unaccel;
    stub_pointer_motion_calls += 1;
}

pub export fn arrange(arg_m: [*c]Monitor, arg_want_animation: bool, arg_from_view: bool) void {
    var m = arg_m;
    _ = &m;
    var want_animation = arg_want_animation;
    _ = &want_animation;
    var from_view = arg_from_view;
    _ = &from_view;
    _ = &m;
    _ = &want_animation;
    _ = &from_view;
    stub_arrange_calls += 1;
}

pub export fn bar_update_lock() void {
    stub_bar_update_lock_calls += 1;
}

pub export fn rearm_idle_check() void {
    stub_rearm_calls += 1;
}

pub export var stub_set_inhibited_calls: c_int = 0;

pub export var stub_last_inhibited: bool = false;

pub export var stub_root_surface: [*c]struct_wlr_surface = null;

pub export fn wlr_idle_notifier_v1_set_inhibited(arg_notifier: [*c]struct_wlr_idle_notifier_v1, arg_inhibited: bool) void {
    var notifier = arg_notifier;
    _ = &notifier;
    var inhibited = arg_inhibited;
    _ = &inhibited;
    _ = &notifier;
    stub_set_inhibited_calls += 1;
    stub_last_inhibited = inhibited;
}

pub export fn wlr_surface_get_root_surface(arg_surface: [*c]struct_wlr_surface) [*c]struct_wlr_surface {
    var surface = arg_surface;
    _ = &surface;
    return if (stub_root_surface != null) stub_root_surface else surface;
}

pub export var stub_scene_enable_calls: c_int = 0;

pub export var stub_scene_position_calls: c_int = 0;

pub export var stub_scene_destroy_calls: c_int = 0;

pub export var stub_scene_enabled_value: c_int = -@as(c_int, 1);

pub export var stub_scene_x: i32 = 0;

pub export var stub_scene_y: i32 = 0;

pub export var stub_subtree_result: [*c]struct_wlr_scene_tree = null;

pub export var stub_tree_create_result: [*c]struct_wlr_scene_tree = null;

pub export var stub_scene_buffer: [*c]struct_wlr_scene_buffer = null;

pub export var stub_scene_surface: [*c]struct_wlr_scene_surface = null;

pub export fn wlr_scene_node_set_enabled(arg_node: [*c]struct_wlr_scene_node, arg_enabled: bool) void {
    var node = arg_node;
    _ = &node;
    var enabled = arg_enabled;
    _ = &enabled;
    node.*.enabled = enabled;
    stub_scene_enable_calls += 1;
    stub_scene_enabled_value = if (enabled) @as(c_int, 1) else @as(c_int, 0);
}

pub export fn wlr_scene_node_set_position(arg_node: [*c]struct_wlr_scene_node, arg_x: i32, arg_y: i32) void {
    var node = arg_node;
    _ = &node;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    node.*.x = x;
    node.*.y = y;
    stub_scene_position_calls += 1;
    stub_scene_x = x;
    stub_scene_y = y;
}

pub export fn wlr_scene_node_destroy(arg_node: [*c]struct_wlr_scene_node) void {
    var node = arg_node;
    _ = &node;
    _ = &node;
    stub_scene_destroy_calls += 1;
}

pub export fn wlr_scene_tree_create(arg_parent: [*c]struct_wlr_scene_tree) [*c]struct_wlr_scene_tree {
    var parent = arg_parent;
    _ = &parent;
    _ = &parent;
    return stub_tree_create_result;
}

pub export fn wlr_scene_subsurface_tree_create(arg_parent: [*c]struct_wlr_scene_tree, arg_surface: [*c]struct_wlr_surface) [*c]struct_wlr_scene_tree {
    var parent = arg_parent;
    _ = &parent;
    var surface = arg_surface;
    _ = &surface;
    _ = &parent;
    _ = &surface;
    return stub_subtree_result;
}

pub export fn wlr_scene_buffer_from_node(arg_node: [*c]struct_wlr_scene_node) [*c]struct_wlr_scene_buffer {
    var node = arg_node;
    _ = &node;
    _ = &node;
    return stub_scene_buffer;
}

pub export fn wlr_scene_surface_try_from_buffer(arg_buffer: [*c]struct_wlr_scene_buffer) [*c]struct_wlr_scene_surface {
    var buffer = arg_buffer;
    _ = &buffer;
    _ = &buffer;
    return stub_scene_surface;
}

pub export var stub_locked_sent: c_int = 0;

pub export var stub_lock_destroyed: c_int = 0;

pub export var stub_configure_calls: c_int = 0;

pub export var stub_configure_w: u32 = 0;

pub export var stub_configure_h: u32 = 0;

pub export var stub_clear_focus_calls: c_int = 0;

pub export var stub_keyboard: struct_wlr_keyboard = struct_wlr_keyboard{
    .base = struct_wlr_input_device{
        .type = 0,
        .name = null,
        .events = @import("std").mem.zeroes(@TypeOf(@as(struct_wlr_input_device, undefined).events)),
        .data = null,
    },
    .impl = null,
    .group = null,
    .keymap_string = null,
    .keymap_size = 0,
    .keymap_fd = 0,
    .keymap = null,
    .xkb_state = null,
    .led_indexes = @import("std").mem.zeroes([5]xkb_led_index_t),
    .mod_indexes = @import("std").mem.zeroes([8]xkb_mod_index_t),
    .leds = 0,
    .keycodes = @import("std").mem.zeroes([32]u32),
    .num_keycodes = 0,
    .modifiers = @import("std").mem.zeroes(struct_wlr_keyboard_modifiers),
    .repeat_info = @import("std").mem.zeroes(@TypeOf(@as(struct_wlr_keyboard, undefined).repeat_info)),
    .events = @import("std").mem.zeroes(@TypeOf(@as(struct_wlr_keyboard, undefined).events)),
    .data = null,
};

pub export var stub_focused_surface: [*c]struct_wlr_surface = null;

pub export fn wlr_session_lock_v1_send_locked(arg_lock: [*c]struct_wlr_session_lock_v1) void {
    var lock = arg_lock;
    _ = &lock;
    _ = &lock;
    stub_locked_sent += 1;
}

pub export fn wlr_session_lock_v1_destroy(arg_lock: [*c]struct_wlr_session_lock_v1) void {
    var lock = arg_lock;
    _ = &lock;
    _ = &lock;
    stub_lock_destroyed += 1;
}

pub export fn wlr_session_lock_surface_v1_configure(arg_lock_surface: [*c]struct_wlr_session_lock_surface_v1, arg_width: u32, arg_height: u32) u32 {
    var lock_surface = arg_lock_surface;
    _ = &lock_surface;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = &lock_surface;
    stub_configure_calls += 1;
    stub_configure_w = width;
    stub_configure_h = height;
    return 1;
}

pub export fn wlr_seat_keyboard_notify_clear_focus(arg_seat: [*c]struct_wlr_seat) void {
    var seat = arg_seat;
    _ = &seat;
    _ = &seat;
    stub_clear_focus_calls += 1;
}

pub export fn wlr_seat_get_keyboard(arg_seat: [*c]struct_wlr_seat) [*c]struct_wlr_keyboard {
    var seat = arg_seat;
    _ = &seat;
    _ = &seat;
    return &stub_keyboard;
}

pub export var stub_set_mode_calls: c_int = 0;

pub export var stub_last_mode: c_int = -@as(c_int, 1);

pub export fn wlr_xdg_toplevel_decoration_v1_set_mode(arg_decoration: [*c]struct_wlr_xdg_toplevel_decoration_v1, arg_mode: enum_wlr_xdg_toplevel_decoration_v1_mode) u32 {
    var decoration = arg_decoration;
    _ = &decoration;
    var mode = arg_mode;
    _ = &mode;
    _ = &decoration;
    stub_set_mode_calls += 1;
    stub_last_mode = @bitCast(mode);
    return 0;
}

pub export var stub_grant_calls: c_int = 0;

pub export var stub_reject_calls: c_int = 0;

pub export var stub_lease_result: [*c]struct_wlr_drm_lease_v1 = null;

pub export fn wlr_drm_lease_request_v1_grant(arg_request: [*c]struct_wlr_drm_lease_request_v1) [*c]struct_wlr_drm_lease_v1 {
    var request = arg_request;
    _ = &request;
    _ = &request;
    stub_grant_calls += 1;
    return stub_lease_result;
}

pub export fn wlr_drm_lease_request_v1_reject(arg_request: [*c]struct_wlr_drm_lease_request_v1) void {
    var request = arg_request;
    _ = &request;
    _ = &request;
    stub_reject_calls += 1;
}

pub export var stub_capture_create_calls: c_int = 0;

pub export var stub_accept_calls: c_int = 0;

pub export var stub_capture_source_result: [*c]struct_wlr_ext_image_capture_source_v1 = null;

pub export var stub_last_accept_source: [*c]struct_wlr_ext_image_capture_source_v1 = null;

pub export var stub_capture_output: [*c]struct_wlr_output = null;

pub export var stub_format_entries: [8]struct_wlr_drm_format = @import("std").mem.zeroes([8]struct_wlr_drm_format);

pub export var stub_texture_formats: struct_wlr_drm_format_set = struct_wlr_drm_format_set{
    .len = 0,
    .capacity = 0,
    .formats = null,
};

pub export var stub_texture_formats_valid: c_int = 0;

pub export fn wlr_ext_image_capture_source_v1_create_with_scene_node(arg_node: [*c]struct_wlr_scene_node, arg_event_loop: ?*struct_wl_event_loop, arg_allocator: ?*struct_wlr_allocator, arg_renderer: [*c]struct_wlr_renderer) [*c]struct_wlr_ext_image_capture_source_v1 {
    var node = arg_node;
    _ = &node;
    var event_loop = arg_event_loop;
    _ = &event_loop;
    var allocator = arg_allocator;
    _ = &allocator;
    var renderer = arg_renderer;
    _ = &renderer;
    _ = &node;
    _ = &event_loop;
    _ = &allocator;
    _ = &renderer;
    stub_capture_create_calls += 1;
    return stub_capture_source_result;
}

pub export fn wlr_ext_foreign_toplevel_image_capture_source_manager_v1_request_accept(arg_request: [*c]struct_wlr_ext_foreign_toplevel_image_capture_source_manager_v1_request, arg_source: [*c]struct_wlr_ext_image_capture_source_v1) bool {
    var request = arg_request;
    _ = &request;
    var source = arg_source;
    _ = &source;
    _ = &request;
    stub_accept_calls += 1;
    stub_last_accept_source = source;
    return true;
}

pub export fn wlr_output_try_from_ext_image_capture_source_v1(arg_source: [*c]struct_wlr_ext_image_capture_source_v1) [*c]struct_wlr_output {
    var source = arg_source;
    _ = &source;
    _ = &source;
    return stub_capture_output;
}

pub export fn wlr_renderer_get_texture_formats(arg_renderer: [*c]struct_wlr_renderer, arg_buffer_caps: u32) [*c]const struct_wlr_drm_format_set {
    var renderer = arg_renderer;
    _ = &renderer;
    var buffer_caps = arg_buffer_caps;
    _ = &buffer_caps;
    _ = &renderer;
    _ = &buffer_caps;
    return @ptrCast(@alignCast(if (stub_texture_formats_valid != 0) @as(?*anyopaque, @ptrCast(@alignCast(&stub_texture_formats))) else @as(?*anyopaque, null)));
}

pub export var stub_primary_set_calls: c_int = 0;

pub export var stub_primary_source: [*c]struct_wlr_primary_selection_source = null;

pub export var stub_primary_serial: u32 = 0;

pub export var stub_selection_calls: c_int = 0;

pub export var stub_selection_source: [*c]struct_wlr_data_source = null;

pub export var stub_selection_serial: u32 = 0;

pub export var stub_next_serial: u32 = 42;

pub export var stub_global_interface_result: [*c]const struct_wl_interface = null;

pub export fn wlr_seat_set_primary_selection(arg_seat: [*c]struct_wlr_seat, arg_source: [*c]struct_wlr_primary_selection_source, arg_serial: u32) void {
    var seat = arg_seat;
    _ = &seat;
    var source = arg_source;
    _ = &source;
    var serial = arg_serial;
    _ = &serial;
    _ = &seat;
    stub_primary_set_calls += 1;
    stub_primary_source = source;
    stub_primary_serial = serial;
}

pub export fn wlr_seat_set_selection(arg_seat: [*c]struct_wlr_seat, arg_source: [*c]struct_wlr_data_source, arg_serial: u32) void {
    var seat = arg_seat;
    _ = &seat;
    var source = arg_source;
    _ = &source;
    var serial = arg_serial;
    _ = &serial;
    _ = &seat;
    stub_selection_calls += 1;
    stub_selection_source = source;
    stub_selection_serial = serial;
}

pub export fn wl_display_next_serial(arg_display: ?*struct_wl_display) u32 {
    var display = arg_display;
    _ = &display;
    _ = &display;
    return stub_next_serial;
}

pub export fn wl_global_get_interface(arg_global: ?*const struct_wl_global) [*c]const struct_wl_interface {
    var global = arg_global;
    _ = &global;
    _ = &global;
    return stub_global_interface_result;
}

pub export fn wl_client_get_destroy_listener(arg_client: ?*struct_wl_client, arg_notify: wl_notify_func_t) [*c]struct_wl_listener {
    var client = arg_client;
    _ = &client;
    var notify = arg_notify;
    _ = &notify;
    _ = &client;
    _ = &notify;
    return stub_client_listener;
}

pub export fn wl_client_add_destroy_listener(arg_client: ?*struct_wl_client, arg_listener: [*c]struct_wl_listener) void {
    var client = arg_client;
    _ = &client;
    var listener = arg_listener;
    _ = &listener;
    _ = &client;
    stub_added_destroy_listener = listener;
}

pub export fn clipboard_clear_selection() void {}
pub export fn clipboard_clear_primary() void {}
