const std = @import("std");
const cc_ = @import("cc");
const ffi_ = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const Arg = cc_.Arg;
const Client = cc_.Client;
const Config = cc_.Config;
const DecorateDrawData = cc_.DecorateDrawData;
const KeyMode = cc_.KeyMode;
const KeyboardGroup = cc_.KeyboardGroup;
const Monitor = cc_.Monitor;
const enum_ipc_watch_type = cc_.enum_ipc_watch_type;
const enum_xkb_state_component = cc_.enum_xkb_state_component;
const pixman_region32_t = cc_.pixman_region32_t;
const struct_AcwmServer = cc_.struct_AcwmServer;
const struct_InputDevice = cc_.struct_InputDevice;
const struct_blur_data = cc_.struct_blur_data;
const struct_wl_list = cc_.struct_wl_list;
const struct_wl_listener = cc_.struct_wl_listener;
const struct_wl_signal = cc_.struct_wl_signal;
const struct_wlr_addon_set = ffi_.struct_wlr_addon_set;
const struct_wlr_box = cc_.struct_wlr_box;
const struct_wlr_cursor = cc_.struct_wlr_cursor;
const struct_wlr_input_device = cc_.struct_wlr_input_device;
const struct_wlr_keyboard = cc_.struct_wlr_keyboard;
const struct_wlr_keyboard_group = cc_.struct_wlr_keyboard_group;
const struct_wlr_keyboard_modifiers = cc_.struct_wlr_keyboard_modifiers;
const struct_wlr_scene_tree = cc_.struct_wlr_scene_tree;
const struct_wlr_seat = cc_.struct_wlr_seat;
const struct_wlr_surface = cc_.struct_wlr_surface;
const struct_wlr_surface_state = ffi_.struct_wlr_surface_state;
const struct_wlr_xcursor_manager = cc_.struct_wlr_xcursor_manager;
const struct_xkb_keymap = cc_.struct_xkb_keymap;
const struct_xkb_rule_names = cc_.struct_xkb_rule_names;
const struct_xkb_state = cc_.struct_xkb_state;
const xkb_layout_index_t = cc_.xkb_layout_index_t;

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

pub export var stub_surface: struct_wlr_surface = struct_wlr_surface{
    .resource = null,
    .compositor = null,
    .buffer = null,
    .buffer_damage = @import("std").mem.zeroes(pixman_region32_t),
    .opaque_region = @import("std").mem.zeroes(pixman_region32_t),
    .input_region = @import("std").mem.zeroes(pixman_region32_t),
    .current = @import("std").mem.zeroes(struct_wlr_surface_state),
    .pending = @import("std").mem.zeroes(struct_wlr_surface_state),
    .cached = @import("std").mem.zeroes(struct_wl_list),
    .mapped = false,
    .role = null,
    .role_resource = null,
    .events = @import("std").mem.zeroes(@TypeOf(@as(struct_wlr_surface, undefined).events)),
    .current_outputs = @import("std").mem.zeroes(struct_wl_list),
    .addons = @import("std").mem.zeroes(struct_wlr_addon_set),
    .data = null,
    .WLR_PRIVATE = @import("std").mem.zeroes(@TypeOf(@as(struct_wlr_surface, undefined).WLR_PRIVATE)),
};

pub export var stub_unmapped_surface: struct_wlr_surface = struct_wlr_surface{
    .resource = null,
    .compositor = null,
    .buffer = null,
    .buffer_damage = @import("std").mem.zeroes(pixman_region32_t),
    .opaque_region = @import("std").mem.zeroes(pixman_region32_t),
    .input_region = @import("std").mem.zeroes(pixman_region32_t),
    .current = @import("std").mem.zeroes(struct_wlr_surface_state),
    .pending = @import("std").mem.zeroes(struct_wlr_surface_state),
    .cached = @import("std").mem.zeroes(struct_wl_list),
    .mapped = false,
    .role = null,
    .role_resource = null,
    .events = @import("std").mem.zeroes(@TypeOf(@as(struct_wlr_surface, undefined).events)),
    .current_outputs = @import("std").mem.zeroes(struct_wl_list),
    .addons = @import("std").mem.zeroes(struct_wlr_addon_set),
    .data = null,
    .WLR_PRIVATE = @import("std").mem.zeroes(@TypeOf(@as(struct_wlr_surface, undefined).WLR_PRIVATE)),
};

pub export var stub_unmapped_client: [*c]Client = null;

pub export var stub_group: KeyboardGroup = @import("std").mem.zeroes(KeyboardGroup);

pub export var stub_kbgroup: struct_wlr_keyboard_group = @import("std").mem.zeroes(struct_wlr_keyboard_group);

pub export var stub_tkb: struct_wlr_keyboard = @import("std").mem.zeroes(struct_wlr_keyboard);

pub export var stub_dev_kb: struct_wlr_input_device = @import("std").mem.zeroes(struct_wlr_input_device);

pub export var stub_dev_ptr: struct_wlr_input_device = @import("std").mem.zeroes(struct_wlr_input_device);

pub export var stub_id_kb: struct_InputDevice = @import("std").mem.zeroes(struct_InputDevice);

pub export var stub_id_standalone: struct_InputDevice = @import("std").mem.zeroes(struct_InputDevice);

pub export var stub_id_ptr: struct_InputDevice = @import("std").mem.zeroes(struct_InputDevice);

pub export var stub_current_layout: u32 = 0;

pub export var stub_num_layouts: u32 = 3;

pub export var stub_error_calls: c_int = 0;

pub export var stub_printstatus_calls: c_int = 0;

pub export var stub_notify_mod_calls: c_int = 0;

pub export var stub_notify_group: u32 = 99;

pub export var stub_seat_set_calls: c_int = 0;

pub export var stub_seat_mod_calls: c_int = 0;

pub export var stub_switch_view_calls: c_int = 0;

pub export var stub_switch_view_ui: u32 = 0;

pub export var stub_switch_view_anim: bool = true;

pub export var stub_focus_calls: c_int = 0;

pub export var stub_focus_client: [*c]Client = null;

pub export var stub_unmanaged_calls: c_int = 0;

pub export var stub_popup_calls: c_int = 0;

pub export var stub_is_unmanaged: bool = false;

pub export var stub_is_popup: bool = false;

pub export var stub_backup_calls: c_int = 0;

pub export var stub_backup_client: [*c]Client = null;

pub export var stub_restore_calls: c_int = 0;

pub export var stub_restore_client: [*c]Client = null;

pub export var stub_refresh_calls: c_int = 0;

pub export var stub_arrange_calls: c_int = 0;

pub export var stub_begin_jump_calls: c_int = 0;

pub export var stub_finish_jump_calls: c_int = 0;

pub export var stub_pointer_clear_calls: c_int = 0;

pub export var stub_cursor_activity_calls: c_int = 0;

pub export var stub_set_xcursor_calls: c_int = 0;

pub export fn get_tags_first_tag(arg_tags_1: u32) u32 {
    var tags_1 = arg_tags_1;
    _ = &tags_1;
    return tags_1 & (~tags_1 +% @as(u32, 1));
}

pub export fn get_tags_first_tag_num(arg_tags_1: u32) u32 {
    var tags_1 = arg_tags_1;
    _ = &tags_1;
    var n: u32 = 0;
    _ = &n;
    {
        var i: u32 = 0;
        _ = &i;
        while (i < @as(u32, 32)) : (i +%= 1) if ((tags_1 & (@as(c_uint, 1) << @intCast(i))) != 0) {
            n = i +% @as(u32, 1);
            break;
        };
    }
    return n;
}

pub export fn client_switch_view(arg_arg: [*c]const Arg, arg_animate: bool) void {
    var arg = arg_arg;
    _ = &arg;
    var animate = arg_animate;
    _ = &animate;
    stub_switch_view_calls += 1;
    stub_switch_view_ui = arg.*.ui;
    stub_switch_view_anim = animate;
}

pub export fn client_focus(arg_c: [*c]Client, arg_lift: i32) void {
    var c = arg_c;
    _ = &c;
    var lift = arg_lift;
    _ = &lift;
    _ = &lift;
    stub_focus_calls += 1;
    stub_focus_client = c;
}

pub export fn client_is_unmanaged(arg_c: [*c]Client) i32 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_unmanaged_calls += 1;
    return if (stub_is_unmanaged) @as(c_int, 1) else @as(c_int, 0);
}

pub export fn client_is_x11_popup(arg_c: [*c]Client) i32 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_popup_calls += 1;
    return if (stub_is_popup) @as(c_int, 1) else @as(c_int, 0);
}

pub export fn client_surface(arg_c: [*c]Client) [*c]struct_wlr_surface {
    var c = arg_c;
    _ = &c;
    if (c == stub_unmapped_client) return &stub_unmapped_surface;
    return &stub_surface;
}

pub export fn overview_backup(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    stub_backup_calls += 1;
    stub_backup_client = c;
}

pub export fn overview_restore(arg_c: [*c]Client, arg_arg: [*c]const Arg) void {
    var c = arg_c;
    _ = &c;
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    stub_restore_calls += 1;
    stub_restore_client = c;
}

pub export fn refresh_monitors_workspaces_status(arg_m: [*c]Monitor) void {
    var m = arg_m;
    _ = &m;
    _ = &m;
    stub_refresh_calls += 1;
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

pub export fn begin_jump_mode(arg_m: [*c]Monitor) void {
    var m = arg_m;
    _ = &m;
    _ = &m;
    stub_begin_jump_calls += 1;
}

pub export fn finish_jump_mode(arg_m: [*c]Monitor) void {
    var m = arg_m;
    _ = &m;
    _ = &m;
    stub_finish_jump_calls += 1;
}

pub export fn printstatus(arg_type: enum_ipc_watch_type) void {
    var @"type" = arg_type;
    _ = &@"type";
    _ = &@"type";
    stub_printstatus_calls += 1;
}

pub export fn wlr_seat_pointer_clear_focus(arg_seat: ?*struct_wlr_seat) void {
    var seat = arg_seat;
    _ = &seat;
    _ = &seat;
    stub_pointer_clear_calls += 1;
}

pub export fn pointer_cursor_activity() void {
    stub_cursor_activity_calls += 1;
}

pub export fn wlr_cursor_set_xcursor(arg_cursor: ?*struct_wlr_cursor, arg_manager: ?*struct_wlr_xcursor_manager, arg_name: [*c]const u8) void {
    var cursor = arg_cursor;
    _ = &cursor;
    var manager = arg_manager;
    _ = &manager;
    var name = arg_name;
    _ = &name;
    _ = &cursor;
    _ = &manager;
    _ = &name;
    stub_set_xcursor_calls += 1;
}

pub export fn xkb_state_serialize_layout(arg_state: ?*struct_xkb_state, arg_comp: enum_xkb_state_component) xkb_layout_index_t {
    var state = arg_state;
    _ = &state;
    var comp = arg_comp;
    _ = &comp;
    _ = &state;
    _ = &comp;
    return stub_current_layout;
}

pub export fn xkb_keymap_num_layouts(arg_keymap: ?*struct_xkb_keymap) xkb_layout_index_t {
    var keymap = arg_keymap;
    _ = &keymap;
    _ = &keymap;
    return stub_num_layouts;
}

pub export fn wlr_keyboard_notify_modifiers(arg_keyboard: [*c]struct_wlr_keyboard, arg_depressed: u32, arg_latched: u32, arg_locked: u32, arg_group: xkb_layout_index_t) void {
    var keyboard = arg_keyboard;
    _ = &keyboard;
    var depressed = arg_depressed;
    _ = &depressed;
    var latched = arg_latched;
    _ = &latched;
    var locked = arg_locked;
    _ = &locked;
    var group = arg_group;
    _ = &group;
    _ = &keyboard;
    _ = &depressed;
    _ = &latched;
    _ = &locked;
    stub_notify_mod_calls += 1;
    stub_notify_group = group;
}

pub export fn wlr_seat_set_keyboard(arg_seat: ?*struct_wlr_seat, arg_keyboard: [*c]struct_wlr_keyboard) void {
    var seat = arg_seat;
    _ = &seat;
    var keyboard = arg_keyboard;
    _ = &keyboard;
    _ = &seat;
    _ = &keyboard;
    stub_seat_set_calls += 1;
}

pub export fn wlr_seat_keyboard_notify_modifiers(arg_seat: ?*struct_wlr_seat, arg_modifiers: [*c]struct_wlr_keyboard_modifiers) void {
    var seat = arg_seat;
    _ = &seat;
    var modifiers = arg_modifiers;
    _ = &modifiers;
    _ = &seat;
    _ = &modifiers;
    stub_seat_mod_calls += 1;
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
