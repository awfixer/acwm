//! Native Zig port of acwm-launch/acwm-launch.c (C Wayland client API via client_ffi).

const std = @import("std");
const c_ = @import("client_ffi");
const struct_xkb_context = c_.struct_xkb_context;
const struct_xkb_keymap = c_.struct_xkb_keymap;
const struct_xkb_state = c_.struct_xkb_state;
const enum_xkb_keymap_compile_flags = c_.enum_xkb_keymap_compile_flags;
const union_unnamed_31 = @TypeOf(@as(c_.struct_sigaction, undefined).__sigaction_handler);
extern "c" fn tolower(ch: c_int) c_int;
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const AF_UNIX = c_.AF_UNIX;
const MSG_NOSIGNAL = c_.MSG_NOSIGNAL;
const POLLERR = c_.POLLERR;
const POLLHUP = c_.POLLHUP;
const SOCK_CLOEXEC = c_.SOCK_CLOEXEC;
const SOCK_STREAM = c_.SOCK_STREAM;
const accept = c_.accept;
const bind = c_.bind;
const listen = c_.listen;
const recv = c_.recv;
const send = c_.send;
const socket = c_.socket;
const unlink = c_.unlink;
const struct_sockaddr_un = c_.struct_sockaddr_un;
const CAIRO_ANTIALIAS_BEST = c_.CAIRO_ANTIALIAS_BEST;
const CAIRO_FORMAT_ARGB32 = c_.CAIRO_FORMAT_ARGB32;
const CAIRO_OPERATOR_OVER = c_.CAIRO_OPERATOR_OVER;
const CAIRO_OPERATOR_SOURCE = c_.CAIRO_OPERATOR_SOURCE;
const CAIRO_STATUS_SUCCESS = c_.CAIRO_STATUS_SUCCESS;
const DIR = c_.DIR;
const EAGAIN = c_.EAGAIN;
const EINTR = c_.EINTR;
const EXIT_FAILURE = c_.EXIT_FAILURE;
const EXIT_SUCCESS = c_.EXIT_SUCCESS;
const GdkPixbuf = c_.GdkPixbuf;
const MAP_PRIVATE = c_.MAP_PRIVATE;
const MAP_SHARED = c_.MAP_SHARED;
const MFD_CLOEXEC = c_.MFD_CLOEXEC;
const M_PI = c_.M_PI;
const PANGO_ELLIPSIZE_END = c_.PANGO_ELLIPSIZE_END;
const PANGO_SCALE = c_.PANGO_SCALE;
const POLLIN = c_.POLLIN;
const PROT_READ = c_.PROT_READ;
const PROT_WRITE = c_.PROT_WRITE;
const PangoFontDescription = c_.PangoFontDescription;
const PangoLayout = c_.PangoLayout;
const SIGINT = c_.SIGINT;
const SIGTERM = c_.SIGTERM;
const WL_BUFFER_DESTROY = c_.WL_BUFFER_DESTROY;
const WL_COMPOSITOR_CREATE_SURFACE = c_.WL_COMPOSITOR_CREATE_SURFACE;
const WL_DISPLAY_GET_REGISTRY = c_.WL_DISPLAY_GET_REGISTRY;
const WL_KEYBOARD_KEYMAP_FORMAT_XKB_V1 = c_.WL_KEYBOARD_KEYMAP_FORMAT_XKB_V1;
const WL_KEYBOARD_KEY_STATE_PRESSED = c_.WL_KEYBOARD_KEY_STATE_PRESSED;
const WL_POINTER_AXIS_VERTICAL_SCROLL = c_.WL_POINTER_AXIS_VERTICAL_SCROLL;
const WL_POINTER_BUTTON_STATE_RELEASED = c_.WL_POINTER_BUTTON_STATE_RELEASED;
const WL_REGISTRY_BIND = c_.WL_REGISTRY_BIND;
const WL_SEAT_CAPABILITY_KEYBOARD = c_.WL_SEAT_CAPABILITY_KEYBOARD;
const WL_SEAT_CAPABILITY_POINTER = c_.WL_SEAT_CAPABILITY_POINTER;
const WL_SEAT_GET_KEYBOARD = c_.WL_SEAT_GET_KEYBOARD;
const WL_SEAT_GET_POINTER = c_.WL_SEAT_GET_POINTER;
const WL_SHM_CREATE_POOL = c_.WL_SHM_CREATE_POOL;
const WL_SHM_FORMAT_ARGB8888 = c_.WL_SHM_FORMAT_ARGB8888;
const WL_SHM_POOL_CREATE_BUFFER = c_.WL_SHM_POOL_CREATE_BUFFER;
const WL_SHM_POOL_DESTROY = c_.WL_SHM_POOL_DESTROY;
const WL_SURFACE_ATTACH = c_.WL_SURFACE_ATTACH;
const WL_SURFACE_COMMIT = c_.WL_SURFACE_COMMIT;
const WL_SURFACE_DAMAGE_BUFFER = c_.WL_SURFACE_DAMAGE_BUFFER;
const WL_SURFACE_DESTROY = c_.WL_SURFACE_DESTROY;
const WL_SURFACE_SET_BUFFER_SCALE = c_.WL_SURFACE_SET_BUFFER_SCALE;
const XKB_CONTEXT_NO_FLAGS = c_.XKB_CONTEXT_NO_FLAGS;
const XKB_KEYMAP_COMPILE_NO_FLAGS = c_.XKB_KEYMAP_COMPILE_NO_FLAGS;
const XKB_KEYMAP_FORMAT_TEXT_V1 = c_.XKB_KEYMAP_FORMAT_TEXT_V1;
const XKB_KEY_BackSpace = c_.XKB_KEY_BackSpace;
const XKB_KEY_Delete = c_.XKB_KEY_Delete;
const XKB_KEY_Down = c_.XKB_KEY_Down;
const XKB_KEY_Escape = c_.XKB_KEY_Escape;
const XKB_KEY_ISO_Left_Tab = c_.XKB_KEY_ISO_Left_Tab;
const XKB_KEY_KP_Enter = c_.XKB_KEY_KP_Enter;
const XKB_KEY_KP_Tab = c_.XKB_KEY_KP_Tab;
const XKB_KEY_Return = c_.XKB_KEY_Return;
const XKB_KEY_Tab = c_.XKB_KEY_Tab;
const XKB_KEY_Up = c_.XKB_KEY_Up;
const XKB_KEY_u = c_.XKB_KEY_u;
const XKB_KEY_w = c_.XKB_KEY_w;
const XKB_STATE_MODS_EFFECTIVE = c_.XKB_STATE_MODS_EFFECTIVE;
const ZWLR_FOREIGN_TOPLEVEL_HANDLE_V1_ACTIVATE = c_.ZWLR_FOREIGN_TOPLEVEL_HANDLE_V1_ACTIVATE;
const ZWLR_FOREIGN_TOPLEVEL_HANDLE_V1_DESTROY = c_.ZWLR_FOREIGN_TOPLEVEL_HANDLE_V1_DESTROY;
const ZWLR_LAYER_SHELL_V1_DESTROY = c_.ZWLR_LAYER_SHELL_V1_DESTROY;
const ZWLR_LAYER_SHELL_V1_GET_LAYER_SURFACE = c_.ZWLR_LAYER_SHELL_V1_GET_LAYER_SURFACE;
const ZWLR_LAYER_SHELL_V1_LAYER_OVERLAY = c_.ZWLR_LAYER_SHELL_V1_LAYER_OVERLAY;
const ZWLR_LAYER_SURFACE_V1_ACK_CONFIGURE = c_.ZWLR_LAYER_SURFACE_V1_ACK_CONFIGURE;
const ZWLR_LAYER_SURFACE_V1_DESTROY = c_.ZWLR_LAYER_SURFACE_V1_DESTROY;
const ZWLR_LAYER_SURFACE_V1_KEYBOARD_INTERACTIVITY_EXCLUSIVE = c_.ZWLR_LAYER_SURFACE_V1_KEYBOARD_INTERACTIVITY_EXCLUSIVE;
const ZWLR_LAYER_SURFACE_V1_SET_EXCLUSIVE_ZONE = c_.ZWLR_LAYER_SURFACE_V1_SET_EXCLUSIVE_ZONE;
const ZWLR_LAYER_SURFACE_V1_SET_KEYBOARD_INTERACTIVITY = c_.ZWLR_LAYER_SURFACE_V1_SET_KEYBOARD_INTERACTIVITY;
const ZWLR_LAYER_SURFACE_V1_SET_SIZE = c_.ZWLR_LAYER_SURFACE_V1_SET_SIZE;
const __S_IEXEC = c_.__S_IEXEC;
const __S_IFMT = c_.__S_IFMT;
const __S_IFREG = c_.__S_IFREG;
const __errno_location = c_.__errno_location;
const __mode_t = c_.__mode_t;
const __sigset_t = c_.__sigset_t;
const __syscall_slong_t = c_.__syscall_slong_t;
const _exit = c_._exit;
const atoi = c_.atoi;
const cairo_arc = c_.cairo_arc;
const cairo_create = c_.cairo_create;
const cairo_destroy = c_.cairo_destroy;
const cairo_fill = c_.cairo_fill;
const cairo_image_surface_create = c_.cairo_image_surface_create;
const cairo_image_surface_create_for_data = c_.cairo_image_surface_create_for_data;
const cairo_image_surface_get_data = c_.cairo_image_surface_get_data;
const cairo_image_surface_get_height = c_.cairo_image_surface_get_height;
const cairo_image_surface_get_stride = c_.cairo_image_surface_get_stride;
const cairo_image_surface_get_width = c_.cairo_image_surface_get_width;
const cairo_move_to = c_.cairo_move_to;
const cairo_paint = c_.cairo_paint;
const cairo_paint_with_alpha = c_.cairo_paint_with_alpha;
const cairo_rectangle = c_.cairo_rectangle;
const cairo_scale = c_.cairo_scale;
const cairo_set_antialias = c_.cairo_set_antialias;
const cairo_set_operator = c_.cairo_set_operator;
const cairo_set_source_rgba = c_.cairo_set_source_rgba;
const cairo_set_source_surface = c_.cairo_set_source_surface;
const cairo_status_t = c_.cairo_status_t;
const cairo_surface_destroy = c_.cairo_surface_destroy;
const cairo_surface_flush = c_.cairo_surface_flush;
const cairo_surface_mark_dirty = c_.cairo_surface_mark_dirty;
const cairo_surface_status = c_.cairo_surface_status;
const cairo_surface_t = c_.cairo_surface_t;
const cairo_t = c_.cairo_t;
const calloc = c_.calloc;
const close = c_.close;
const closedir = c_.closedir;
const connect = c_.connect;
const execl = c_.execl;
const execlp = c_.execlp;
const execvp = c_.execvp;
const fabs = c_.fabs;
const fork = c_.fork;
const fprintf = c_.fprintf;
const free = c_.free;
const ftruncate = c_.ftruncate;
const g_object_unref = c_.g_object_unref;
const gdk_pixbuf_get_height = c_.gdk_pixbuf_get_height;
const gdk_pixbuf_get_n_channels = c_.gdk_pixbuf_get_n_channels;
const gdk_pixbuf_get_pixels = c_.gdk_pixbuf_get_pixels;
const gdk_pixbuf_get_rowstride = c_.gdk_pixbuf_get_rowstride;
const gdk_pixbuf_get_width = c_.gdk_pixbuf_get_width;
const gdk_pixbuf_new_from_file_at_size = c_.gdk_pixbuf_new_from_file_at_size;
const getenv = c_.getenv;
const getopt = c_.getopt;
const guchar = c_.guchar;
const index = c_.index;
const link = c_.link;
const malloc = c_.malloc;
const memcpy = c_.memcpy;
const memfd_create = c_.memfd_create;
const memset = c_.memset;
const mmap = c_.mmap;
const munmap = c_.munmap;
const opendir = c_.opendir;
const pango_cairo_create_layout = c_.pango_cairo_create_layout;
const pango_cairo_show_layout = c_.pango_cairo_show_layout;
const pango_font_description_free = c_.pango_font_description_free;
const pango_font_description_from_string = c_.pango_font_description_from_string;
const pango_layout_get_pixel_size = c_.pango_layout_get_pixel_size;
const pango_layout_set_ellipsize = c_.pango_layout_set_ellipsize;
const pango_layout_set_font_description = c_.pango_layout_set_font_description;
const pango_layout_set_single_paragraph_mode = c_.pango_layout_set_single_paragraph_mode;
const pango_layout_set_text = c_.pango_layout_set_text;
const pango_layout_set_width = c_.pango_layout_set_width;
const pid_t = c_.pid_t;
const poll = c_.poll;
const qsort = c_.qsort;
const readdir = c_.readdir;
const realloc = c_.realloc;
const sa_handler = c_.sa_handler;
const setsid = c_.setsid;
const sigaction = c_.sigaction;
const sigemptyset = c_.sigemptyset;
const snprintf = c_.snprintf;
const stat = c_.stat;
const strcmp = c_.strcmp;
const strdup = c_.strdup;
const strlen = c_.strlen;
const strndup = c_.strndup;
const strrchr = c_.strrchr;
const strtok_r = c_.strtok_r;
const struct_dirent = c_.struct_dirent;
const struct_pollfd = c_.struct_pollfd;
const struct_sigaction = c_.struct_sigaction;
const struct_stat = c_.struct_stat;
const struct_timespec = c_.struct_timespec;
const struct_wl_array = c_.struct_wl_array;
const struct_wl_buffer = c_.struct_wl_buffer;
const struct_wl_buffer_listener = c_.struct_wl_buffer_listener;
const struct_wl_compositor = c_.struct_wl_compositor;
const struct_wl_display = c_.struct_wl_display;
const struct_wl_interface = c_.struct_wl_interface;
const struct_wl_keyboard = c_.struct_wl_keyboard;
const struct_wl_keyboard_listener = c_.struct_wl_keyboard_listener;
const struct_wl_output = c_.struct_wl_output;
const struct_wl_output_listener = c_.struct_wl_output_listener;
const struct_wl_pointer = c_.struct_wl_pointer;
const struct_wl_pointer_listener = c_.struct_wl_pointer_listener;
const struct_wl_proxy = c_.struct_wl_proxy;
const struct_wl_registry = c_.struct_wl_registry;
const struct_wl_registry_listener = c_.struct_wl_registry_listener;
const struct_wl_seat = c_.struct_wl_seat;
const struct_wl_seat_listener = c_.struct_wl_seat_listener;
const struct_wl_shm = c_.struct_wl_shm;
const struct_wl_shm_pool = c_.struct_wl_shm_pool;
const struct_wl_surface = c_.struct_wl_surface;
const struct_zwlr_foreign_toplevel_handle_v1 = c_.struct_zwlr_foreign_toplevel_handle_v1;
const struct_zwlr_foreign_toplevel_handle_v1_listener = c_.struct_zwlr_foreign_toplevel_handle_v1_listener;
const struct_zwlr_foreign_toplevel_manager_v1 = c_.struct_zwlr_foreign_toplevel_manager_v1;
const struct_zwlr_foreign_toplevel_manager_v1_listener = c_.struct_zwlr_foreign_toplevel_manager_v1_listener;
const struct_zwlr_layer_shell_v1 = c_.struct_zwlr_layer_shell_v1;
const struct_zwlr_layer_surface_v1 = c_.struct_zwlr_layer_surface_v1;
const struct_zwlr_layer_surface_v1_listener = c_.struct_zwlr_layer_surface_v1_listener;
const system = c_.system;
const truncate = c_.truncate;
const waitpid = c_.waitpid;
const wl_buffer = c_.wl_buffer;
const wl_display_connect = c_.wl_display_connect;
const wl_display_disconnect = c_.wl_display_disconnect;
const wl_display_dispatch = c_.wl_display_dispatch;
const wl_display_dispatch_pending = c_.wl_display_dispatch_pending;
const wl_display_flush = c_.wl_display_flush;
const wl_display_get_fd = c_.wl_display_get_fd;
const wl_display_roundtrip = c_.wl_display_roundtrip;
const wl_fixed_t = c_.wl_fixed_t;
const wl_list_init = c_.wl_list_init;
const wl_list_insert = c_.wl_list_insert;
const wl_list_remove = c_.wl_list_remove;
const wl_output = c_.wl_output;
const wl_proxy_add_listener = c_.wl_proxy_add_listener;
const wl_proxy_destroy = c_.wl_proxy_destroy;
const wl_proxy_get_version = c_.wl_proxy_get_version;
const wl_proxy_marshal_flags = c_.wl_proxy_marshal_flags;
const xkb_context_new = c_.xkb_context_new;
const xkb_context_unref = c_.xkb_context_unref;
const xkb_keymap = c_.xkb_keymap;
const xkb_keymap_new_from_buffer = c_.xkb_keymap_new_from_buffer;
const xkb_keymap_unref = c_.xkb_keymap_unref;
const xkb_keysym_t = c_.xkb_keysym_t;
const xkb_keysym_to_utf8 = c_.xkb_keysym_to_utf8;
const xkb_state = c_.xkb_state;
const xkb_state_key_get_syms = c_.xkb_state_key_get_syms;
const xkb_state_mod_name_is_active = c_.xkb_state_mod_name_is_active;
const xkb_state_new = c_.xkb_state_new;
const xkb_state_unref = c_.xkb_state_unref;
const xkb_state_update_mask = c_.xkb_state_update_mask;
const struct_wl_list = c_.struct_wl_list;

pub extern const wl_buffer_interface: struct_wl_interface;
pub extern const wl_compositor_interface: struct_wl_interface;
pub extern const wl_keyboard_interface: struct_wl_interface;
pub extern const wl_output_interface: struct_wl_interface;
pub extern const wl_pointer_interface: struct_wl_interface;
pub extern const wl_registry_interface: struct_wl_interface;
pub extern const wl_seat_interface: struct_wl_interface;
pub extern const wl_shm_interface: struct_wl_interface;
pub extern const wl_shm_pool_interface: struct_wl_interface;
pub extern const wl_surface_interface: struct_wl_interface;
pub extern const zwlr_foreign_toplevel_manager_v1_interface: struct_wl_interface;
pub extern const zwlr_layer_shell_v1_interface: struct_wl_interface;
pub extern const zwlr_layer_surface_v1_interface: struct_wl_interface;

pub const struct_acwm_launch_entry = extern struct {
    name: [*c]u8 = null,
    desc: [*c]u8 = null,
    icon: [*c]u8 = null,
    exec: [*c]u8 = null,
    exec_path: [*c]u8 = null,
    ids: [*c][*c]u8 = null,
    ids_len: usize = 0,
    terminal: bool = false,
    is_appimage: bool = false,
    is_window: bool = false,
    toplevel: ?*struct_zwlr_foreign_toplevel_handle_v1 = null,
    running: bool = false,
    icon_surface: ?*cairo_surface_t = null,
};

pub const ACWM_LAUNCH_PAD: c_int = 10;

pub const ACWM_LAUNCH_INPUT_H: c_int = 44;

pub const ACWM_LAUNCH_ROW_H: c_int = 40;

pub const ACWM_LAUNCH_ICON: c_int = 26;

pub const ACWM_LAUNCH_MAX_INPUT: c_int = 256;

pub const acwm_launch_bg: u32 = 336861920;

pub const acwm_launch_row_sel: u32 = 707738342;

pub const acwm_launch_text: u32 = 3907578623;

pub const acwm_launch_dim: u32 = 2392039679;

pub const acwm_launch_accent: u32 = 16764159;

pub const acwm_launch_hairline: u32 = 976897279;

pub const acwm_launch_icon_box: u32 = 1162170248;

pub const struct_acwm_launch_buffer = extern struct {
    wl_buffer: ?*struct_wl_buffer = null,
    data: ?*anyopaque = null,
    size: usize = 0,
    width: c_int = 0,
    height: c_int = 0,
    release: struct_wl_buffer_listener = @import("std").mem.zeroes(struct_wl_buffer_listener),
};

pub const struct_acwm_launch_output = extern struct {
    wl_output: ?*struct_wl_output = null,
    global_name: u32 = 0,
    name: [*c]u8 = null,
    scale: i32 = 0,
    link: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
};

pub const struct_acwm_launch_toplevel = extern struct {
    handle: ?*struct_zwlr_foreign_toplevel_handle_v1 = null,
    app_id: [*c]u8 = null,
    title: [*c]u8 = null,
    closed: bool = false,
};

pub const struct_acwm_launch_state = extern struct {
    display: ?*struct_wl_display = null,
    registry: ?*struct_wl_registry = null,
    compositor: ?*struct_wl_compositor = null,
    shm: ?*struct_wl_shm = null,
    layer_shell: ?*struct_zwlr_layer_shell_v1 = null,
    seat: ?*struct_wl_seat = null,
    pointer: ?*struct_wl_pointer = null,
    keyboard: ?*struct_wl_keyboard = null,
    foreign_manager: ?*struct_zwlr_foreign_toplevel_manager_v1 = null,
    outputs: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    output: ?*struct_wl_output = null,
    scale: i32 = 0,
    surface: ?*struct_wl_surface = null,
    layer_surface: ?*struct_zwlr_layer_surface_v1 = null,
    width: u32 = 0,
    height: u32 = 0,
    target_width: u32 = 0,
    configured: bool = false,
    xkb_ctx: ?*struct_xkb_context = null,
    xkb_keymap: ?*struct_xkb_keymap = null,
    xkb_state: ?*struct_xkb_state = null,
    input: [256]u8 = @import("std").mem.zeroes([256]u8),
    input_len: usize = 0,
    entries: [*c][*c]struct_acwm_launch_entry = null,
    entries_len: usize = 0,
    filtered: [*c]usize = null,
    filtered_len: usize = 0,
    selected: usize = 0,
    toplevels: [*c][*c]struct_acwm_launch_toplevel = null,
    toplevels_len: usize = 0,
    font: [*c]u8 = null,
    desc_font: [*c]u8 = null,
    max_rows: c_int = 0,
    running: bool = false,
    pointer_x: f64 = 0,
    pointer_y: f64 = 0,
    output_name: [*c]u8 = null,
    visible: bool = false,
    daemon_mode: bool = false,
    listen_fd: c_int = -1,
};

pub const toplevel_listener: struct_zwlr_foreign_toplevel_handle_v1_listener = struct_zwlr_foreign_toplevel_handle_v1_listener{
    .title = acwm_launch_toplevel_handle_title,
    .app_id = acwm_launch_toplevel_handle_app_id,
    .output_enter = acwm_launch_toplevel_handle_output_enter,
    .output_leave = acwm_launch_toplevel_handle_output_leave,
    .state = acwm_launch_toplevel_handle_state,
    .done = acwm_launch_toplevel_handle_done,
    .closed = acwm_launch_toplevel_handle_closed,
    .parent = acwm_launch_toplevel_handle_parent,
};

pub const toplevel_manager_listener: struct_zwlr_foreign_toplevel_manager_v1_listener = struct_zwlr_foreign_toplevel_manager_v1_listener{
    .toplevel = acwm_launch_manager_toplevel,
    .finished = acwm_launch_manager_finished,
};

pub const layer_surface_listener: struct_zwlr_layer_surface_v1_listener = struct_zwlr_layer_surface_v1_listener{
    .configure = acwm_launch_layer_configure,
    .closed = acwm_launch_layer_closed,
};

pub const pointer_listener: struct_wl_pointer_listener = struct_wl_pointer_listener{
    .enter = acwm_launch_pointer_enter,
    .leave = acwm_launch_pointer_leave,
    .motion = acwm_launch_pointer_motion,
    .button = acwm_launch_pointer_button,
    .axis = acwm_launch_pointer_axis,
    .frame = acwm_launch_pointer_frame,
    .axis_source = acwm_launch_pointer_axis_source,
    .axis_stop = acwm_launch_pointer_axis_stop,
    .axis_discrete = acwm_launch_pointer_axis_discrete,
    .axis_value120 = null,
    .axis_relative_direction = null,
    .warp = null,
};

pub const keyboard_listener: struct_wl_keyboard_listener = struct_wl_keyboard_listener{
    .keymap = acwm_launch_keyboard_keymap,
    .enter = acwm_launch_keyboard_enter,
    .leave = acwm_launch_keyboard_leave,
    .key = acwm_launch_keyboard_key,
    .modifiers = acwm_launch_keyboard_modifiers,
    .repeat_info = acwm_launch_keyboard_repeat_info,
};

pub const seat_listener: struct_wl_seat_listener = struct_wl_seat_listener{
    .capabilities = acwm_launch_seat_capabilities,
    .name = acwm_launch_seat_name,
};

pub const output_listener: struct_wl_output_listener = struct_wl_output_listener{
    .geometry = acwm_launch_output_geometry,
    .mode = acwm_launch_output_mode,
    .done = acwm_launch_output_done,
    .scale = acwm_launch_output_scale,
    .name = acwm_launch_output_name,
    .description = acwm_launch_output_description,
};

pub const registry_listener: struct_wl_registry_listener = struct_wl_registry_listener{
    .global = acwm_launch_registry_global,
    .global_remove = acwm_launch_registry_global_remove,
};

pub const BTN_LEFT = @as(c_int, 0x110);

pub const ACWM_LAUNCH_NAMESPACE = "acwm-launch";

pub const acwm_launch_buffer = struct_acwm_launch_buffer;

pub const acwm_launch_output = struct_acwm_launch_output;

pub const acwm_launch_toplevel = struct_acwm_launch_toplevel;

pub const acwm_launch_entry = struct_acwm_launch_entry;

pub const acwm_launch_state = struct_acwm_launch_state;

pub extern var optarg: [*c]u8;
pub extern var stderr: ?*c_.FILE;

pub fn wl_fixed_to_double(arg_f: wl_fixed_t) callconv(.c) f64 {
    var f = arg_f;
    _ = &f;
    return @as(f64, @floatFromInt(f)) / @as(f64, 256.0);
}

pub fn wl_display_get_registry(arg_wl_display_1: ?*struct_wl_display) callconv(.c) ?*struct_wl_registry {
    var wl_display_1 = arg_wl_display_1;
    _ = &wl_display_1;
    var registry: ?*struct_wl_proxy = undefined;
    _ = &registry;
    registry = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_display_1)), WL_DISPLAY_GET_REGISTRY, &wl_registry_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_display_1))), 0, @as(?*anyopaque, null));
    return @ptrCast(@alignCast(registry));
}

pub fn wl_registry_add_listener(arg_wl_registry_1: ?*struct_wl_registry, arg_listener: [*c]const struct_wl_registry_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_registry_1 = arg_wl_registry_1;
    _ = &wl_registry_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_registry_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}

pub fn wl_registry_destroy(arg_wl_registry_1: ?*struct_wl_registry) callconv(.c) void {
    var wl_registry_1 = arg_wl_registry_1;
    _ = &wl_registry_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_registry_1)));
}

pub fn wl_registry_bind(arg_wl_registry_1: ?*struct_wl_registry, arg_name: u32, arg_interface: [*c]const struct_wl_interface, arg_version: u32) callconv(.c) ?*anyopaque {
    var wl_registry_1 = arg_wl_registry_1;
    _ = &wl_registry_1;
    var name = arg_name;
    _ = &name;
    var interface = arg_interface;
    _ = &interface;
    var version = arg_version;
    _ = &version;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_registry_1)), WL_REGISTRY_BIND, interface, version, 0, name, interface.*.name, version, @as(?*anyopaque, null));
    return @ptrCast(@alignCast(id));
}

pub fn wl_compositor_destroy(arg_wl_compositor_1: ?*struct_wl_compositor) callconv(.c) void {
    var wl_compositor_1 = arg_wl_compositor_1;
    _ = &wl_compositor_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_compositor_1)));
}

pub fn wl_compositor_create_surface(arg_wl_compositor_1: ?*struct_wl_compositor) callconv(.c) ?*struct_wl_surface {
    var wl_compositor_1 = arg_wl_compositor_1;
    _ = &wl_compositor_1;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_compositor_1)), WL_COMPOSITOR_CREATE_SURFACE, &wl_surface_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_compositor_1))), 0, @as(?*anyopaque, null));
    return @ptrCast(@alignCast(id));
}

pub fn wl_shm_pool_create_buffer(arg_wl_shm_pool_1: ?*struct_wl_shm_pool, arg_offset: i32, arg_width: i32, arg_height: i32, arg_stride: i32, arg_format: u32) callconv(.c) ?*struct_wl_buffer {
    var wl_shm_pool_1 = arg_wl_shm_pool_1;
    _ = &wl_shm_pool_1;
    var offset = arg_offset;
    _ = &offset;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    var stride = arg_stride;
    _ = &stride;
    var format = arg_format;
    _ = &format;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_shm_pool_1)), WL_SHM_POOL_CREATE_BUFFER, &wl_buffer_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_shm_pool_1))), 0, @as(?*anyopaque, null), offset, width, height, stride, format);
    return @ptrCast(@alignCast(id));
}

pub fn wl_shm_pool_destroy(arg_wl_shm_pool_1: ?*struct_wl_shm_pool) callconv(.c) void {
    var wl_shm_pool_1 = arg_wl_shm_pool_1;
    _ = &wl_shm_pool_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_shm_pool_1)), WL_SHM_POOL_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_shm_pool_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}

pub fn wl_shm_destroy(arg_wl_shm_1: ?*struct_wl_shm) callconv(.c) void {
    var wl_shm_1 = arg_wl_shm_1;
    _ = &wl_shm_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_shm_1)));
}

pub fn wl_shm_create_pool(arg_wl_shm_1: ?*struct_wl_shm, arg_fd: i32, arg_size: i32) callconv(.c) ?*struct_wl_shm_pool {
    var wl_shm_1 = arg_wl_shm_1;
    _ = &wl_shm_1;
    var fd = arg_fd;
    _ = &fd;
    var size = arg_size;
    _ = &size;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_shm_1)), WL_SHM_CREATE_POOL, &wl_shm_pool_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_shm_1))), 0, @as(?*anyopaque, null), fd, size);
    return @ptrCast(@alignCast(id));
}

pub fn wl_buffer_add_listener(arg_wl_buffer_1: ?*struct_wl_buffer, arg_listener: [*c]const struct_wl_buffer_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_buffer_1 = arg_wl_buffer_1;
    _ = &wl_buffer_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_buffer_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}

pub fn wl_buffer_destroy(arg_wl_buffer_1: ?*struct_wl_buffer) callconv(.c) void {
    var wl_buffer_1 = arg_wl_buffer_1;
    _ = &wl_buffer_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_buffer_1)), WL_BUFFER_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_buffer_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}

pub fn wl_surface_destroy(arg_wl_surface_1: ?*struct_wl_surface) callconv(.c) void {
    var wl_surface_1 = arg_wl_surface_1;
    _ = &wl_surface_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_surface_1)), WL_SURFACE_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_surface_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}

pub fn wl_surface_attach(arg_wl_surface_1: ?*struct_wl_surface, arg_buffer: ?*struct_wl_buffer, arg_x: i32, arg_y: i32) callconv(.c) void {
    var wl_surface_1 = arg_wl_surface_1;
    _ = &wl_surface_1;
    var buffer = arg_buffer;
    _ = &buffer;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_surface_1)), WL_SURFACE_ATTACH, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_surface_1))), 0, buffer, x, y);
}

pub fn wl_surface_commit(arg_wl_surface_1: ?*struct_wl_surface) callconv(.c) void {
    var wl_surface_1 = arg_wl_surface_1;
    _ = &wl_surface_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_surface_1)), WL_SURFACE_COMMIT, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_surface_1))), 0);
}

pub fn wl_surface_set_buffer_scale(arg_wl_surface_1: ?*struct_wl_surface, arg_scale: i32) callconv(.c) void {
    var wl_surface_1 = arg_wl_surface_1;
    _ = &wl_surface_1;
    var scale = arg_scale;
    _ = &scale;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_surface_1)), WL_SURFACE_SET_BUFFER_SCALE, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_surface_1))), 0, scale);
}

pub fn wl_surface_damage_buffer(arg_wl_surface_1: ?*struct_wl_surface, arg_x: i32, arg_y: i32, arg_width: i32, arg_height: i32) callconv(.c) void {
    var wl_surface_1 = arg_wl_surface_1;
    _ = &wl_surface_1;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_surface_1)), WL_SURFACE_DAMAGE_BUFFER, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_surface_1))), 0, x, y, width, height);
}

pub fn wl_seat_add_listener(arg_wl_seat_1: ?*struct_wl_seat, arg_listener: [*c]const struct_wl_seat_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_seat_1 = arg_wl_seat_1;
    _ = &wl_seat_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_seat_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}

pub fn wl_seat_destroy(arg_wl_seat_1: ?*struct_wl_seat) callconv(.c) void {
    var wl_seat_1 = arg_wl_seat_1;
    _ = &wl_seat_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_seat_1)));
}

pub fn wl_seat_get_pointer(arg_wl_seat_1: ?*struct_wl_seat) callconv(.c) ?*struct_wl_pointer {
    var wl_seat_1 = arg_wl_seat_1;
    _ = &wl_seat_1;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_seat_1)), WL_SEAT_GET_POINTER, &wl_pointer_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_seat_1))), 0, @as(?*anyopaque, null));
    return @ptrCast(@alignCast(id));
}

pub fn wl_seat_get_keyboard(arg_wl_seat_1: ?*struct_wl_seat) callconv(.c) ?*struct_wl_keyboard {
    var wl_seat_1 = arg_wl_seat_1;
    _ = &wl_seat_1;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_seat_1)), WL_SEAT_GET_KEYBOARD, &wl_keyboard_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_seat_1))), 0, @as(?*anyopaque, null));
    return @ptrCast(@alignCast(id));
}

pub fn wl_pointer_add_listener(arg_wl_pointer_1: ?*struct_wl_pointer, arg_listener: [*c]const struct_wl_pointer_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_pointer_1 = arg_wl_pointer_1;
    _ = &wl_pointer_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_pointer_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}

pub fn wl_pointer_destroy(arg_wl_pointer_1: ?*struct_wl_pointer) callconv(.c) void {
    var wl_pointer_1 = arg_wl_pointer_1;
    _ = &wl_pointer_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_pointer_1)));
}

pub fn wl_keyboard_add_listener(arg_wl_keyboard_1: ?*struct_wl_keyboard, arg_listener: [*c]const struct_wl_keyboard_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_keyboard_1 = arg_wl_keyboard_1;
    _ = &wl_keyboard_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_keyboard_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}

pub fn wl_keyboard_destroy(arg_wl_keyboard_1: ?*struct_wl_keyboard) callconv(.c) void {
    var wl_keyboard_1 = arg_wl_keyboard_1;
    _ = &wl_keyboard_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_keyboard_1)));
}

pub fn wl_output_add_listener(arg_wl_output_1: ?*struct_wl_output, arg_listener: [*c]const struct_wl_output_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_output_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}

pub fn wl_output_destroy(arg_wl_output_1: ?*struct_wl_output) callconv(.c) void {
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_output_1)));
}

pub fn zwlr_foreign_toplevel_manager_v1_add_listener(arg_zwlr_foreign_toplevel_manager_v1_1: ?*struct_zwlr_foreign_toplevel_manager_v1, arg_listener: [*c]const struct_zwlr_foreign_toplevel_manager_v1_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var zwlr_foreign_toplevel_manager_v1_1 = arg_zwlr_foreign_toplevel_manager_v1_1;
    _ = &zwlr_foreign_toplevel_manager_v1_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(zwlr_foreign_toplevel_manager_v1_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}

pub fn zwlr_foreign_toplevel_manager_v1_destroy(arg_zwlr_foreign_toplevel_manager_v1_1: ?*struct_zwlr_foreign_toplevel_manager_v1) callconv(.c) void {
    var zwlr_foreign_toplevel_manager_v1_1 = arg_zwlr_foreign_toplevel_manager_v1_1;
    _ = &zwlr_foreign_toplevel_manager_v1_1;
    wl_proxy_destroy(@ptrCast(@alignCast(zwlr_foreign_toplevel_manager_v1_1)));
}

pub fn zwlr_foreign_toplevel_handle_v1_add_listener(arg_zwlr_foreign_toplevel_handle_v1_1: ?*struct_zwlr_foreign_toplevel_handle_v1, arg_listener: [*c]const struct_zwlr_foreign_toplevel_handle_v1_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var zwlr_foreign_toplevel_handle_v1_1 = arg_zwlr_foreign_toplevel_handle_v1_1;
    _ = &zwlr_foreign_toplevel_handle_v1_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(zwlr_foreign_toplevel_handle_v1_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}

pub fn zwlr_foreign_toplevel_handle_v1_activate(arg_zwlr_foreign_toplevel_handle_v1_1: ?*struct_zwlr_foreign_toplevel_handle_v1, arg_seat: ?*struct_wl_seat) callconv(.c) void {
    var zwlr_foreign_toplevel_handle_v1_1 = arg_zwlr_foreign_toplevel_handle_v1_1;
    _ = &zwlr_foreign_toplevel_handle_v1_1;
    var seat = arg_seat;
    _ = &seat;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwlr_foreign_toplevel_handle_v1_1)), ZWLR_FOREIGN_TOPLEVEL_HANDLE_V1_ACTIVATE, null, wl_proxy_get_version(@ptrCast(@alignCast(zwlr_foreign_toplevel_handle_v1_1))), 0, seat);
}

pub fn zwlr_foreign_toplevel_handle_v1_destroy(arg_zwlr_foreign_toplevel_handle_v1_1: ?*struct_zwlr_foreign_toplevel_handle_v1) callconv(.c) void {
    var zwlr_foreign_toplevel_handle_v1_1 = arg_zwlr_foreign_toplevel_handle_v1_1;
    _ = &zwlr_foreign_toplevel_handle_v1_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwlr_foreign_toplevel_handle_v1_1)), ZWLR_FOREIGN_TOPLEVEL_HANDLE_V1_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(zwlr_foreign_toplevel_handle_v1_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}

pub fn zwlr_layer_shell_v1_get_layer_surface(arg_zwlr_layer_shell_v1_1: ?*struct_zwlr_layer_shell_v1, arg_surface: ?*struct_wl_surface, arg_output: ?*struct_wl_output, arg_layer: u32, arg_namespace: [*c]const u8) callconv(.c) ?*struct_zwlr_layer_surface_v1 {
    var zwlr_layer_shell_v1_1 = arg_zwlr_layer_shell_v1_1;
    _ = &zwlr_layer_shell_v1_1;
    var surface = arg_surface;
    _ = &surface;
    var output = arg_output;
    _ = &output;
    var layer = arg_layer;
    _ = &layer;
    var namespace = arg_namespace;
    _ = &namespace;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwlr_layer_shell_v1_1)), ZWLR_LAYER_SHELL_V1_GET_LAYER_SURFACE, &zwlr_layer_surface_v1_interface, wl_proxy_get_version(@ptrCast(@alignCast(zwlr_layer_shell_v1_1))), 0, @as(?*anyopaque, null), surface, output, layer, namespace);
    return @ptrCast(@alignCast(id));
}

pub fn zwlr_layer_shell_v1_destroy(arg_zwlr_layer_shell_v1_1: ?*struct_zwlr_layer_shell_v1) callconv(.c) void {
    var zwlr_layer_shell_v1_1 = arg_zwlr_layer_shell_v1_1;
    _ = &zwlr_layer_shell_v1_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwlr_layer_shell_v1_1)), ZWLR_LAYER_SHELL_V1_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(zwlr_layer_shell_v1_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}

pub fn zwlr_layer_surface_v1_add_listener(arg_zwlr_layer_surface_v1_1: ?*struct_zwlr_layer_surface_v1, arg_listener: [*c]const struct_zwlr_layer_surface_v1_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var zwlr_layer_surface_v1_1 = arg_zwlr_layer_surface_v1_1;
    _ = &zwlr_layer_surface_v1_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(zwlr_layer_surface_v1_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}

pub fn zwlr_layer_surface_v1_set_size(arg_zwlr_layer_surface_v1_1: ?*struct_zwlr_layer_surface_v1, arg_width: u32, arg_height: u32) callconv(.c) void {
    var zwlr_layer_surface_v1_1 = arg_zwlr_layer_surface_v1_1;
    _ = &zwlr_layer_surface_v1_1;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwlr_layer_surface_v1_1)), ZWLR_LAYER_SURFACE_V1_SET_SIZE, null, wl_proxy_get_version(@ptrCast(@alignCast(zwlr_layer_surface_v1_1))), 0, width, height);
}

pub fn zwlr_layer_surface_v1_set_exclusive_zone(arg_zwlr_layer_surface_v1_1: ?*struct_zwlr_layer_surface_v1, arg_zone: i32) callconv(.c) void {
    var zwlr_layer_surface_v1_1 = arg_zwlr_layer_surface_v1_1;
    _ = &zwlr_layer_surface_v1_1;
    var zone = arg_zone;
    _ = &zone;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwlr_layer_surface_v1_1)), ZWLR_LAYER_SURFACE_V1_SET_EXCLUSIVE_ZONE, null, wl_proxy_get_version(@ptrCast(@alignCast(zwlr_layer_surface_v1_1))), 0, zone);
}

pub fn zwlr_layer_surface_v1_set_keyboard_interactivity(arg_zwlr_layer_surface_v1_1: ?*struct_zwlr_layer_surface_v1, arg_keyboard_interactivity: u32) callconv(.c) void {
    var zwlr_layer_surface_v1_1 = arg_zwlr_layer_surface_v1_1;
    _ = &zwlr_layer_surface_v1_1;
    var keyboard_interactivity = arg_keyboard_interactivity;
    _ = &keyboard_interactivity;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwlr_layer_surface_v1_1)), ZWLR_LAYER_SURFACE_V1_SET_KEYBOARD_INTERACTIVITY, null, wl_proxy_get_version(@ptrCast(@alignCast(zwlr_layer_surface_v1_1))), 0, keyboard_interactivity);
}

pub fn zwlr_layer_surface_v1_ack_configure(arg_zwlr_layer_surface_v1_1: ?*struct_zwlr_layer_surface_v1, arg_serial: u32) callconv(.c) void {
    var zwlr_layer_surface_v1_1 = arg_zwlr_layer_surface_v1_1;
    _ = &zwlr_layer_surface_v1_1;
    var serial = arg_serial;
    _ = &serial;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwlr_layer_surface_v1_1)), ZWLR_LAYER_SURFACE_V1_ACK_CONFIGURE, null, wl_proxy_get_version(@ptrCast(@alignCast(zwlr_layer_surface_v1_1))), 0, serial);
}

pub fn zwlr_layer_surface_v1_destroy(arg_zwlr_layer_surface_v1_1: ?*struct_zwlr_layer_surface_v1) callconv(.c) void {
    var zwlr_layer_surface_v1_1 = arg_zwlr_layer_surface_v1_1;
    _ = &zwlr_layer_surface_v1_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwlr_layer_surface_v1_1)), ZWLR_LAYER_SURFACE_V1_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(zwlr_layer_surface_v1_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}

pub var m: struct_acwm_launch_state = @import("std").mem.zeroes(struct_acwm_launch_state);
const LAUNCH_SOCKET_PATH_MAX = 108;
var launch_socket_path: [LAUNCH_SOCKET_PATH_MAX]u8 = std.mem.zeroes([LAUNCH_SOCKET_PATH_MAX]u8);
var launch_socket_path_len: usize = 0;

pub fn acwm_launch_signal(arg_signal_number: c_int) callconv(.c) void {
    var signal_number = arg_signal_number;
    _ = &signal_number;
    _ = &signal_number;
    m.running = false;
}

pub fn rgba_to_cairo(arg_color: u32, arg_r: [*c]f64, arg_g: [*c]f64, arg_b: [*c]f64, arg_a: [*c]f64) callconv(.c) void {
    var color = arg_color;
    _ = &color;
    var r = arg_r;
    _ = &r;
    var g = arg_g;
    _ = &g;
    var b = arg_b;
    _ = &b;
    var a = arg_a;
    _ = &a;
    r.* = @as(f64, @floatFromInt((color >> @intCast(@as(u32, 24))) & @as(u32, 255))) / @as(f64, 255.0);
    g.* = @as(f64, @floatFromInt((color >> @intCast(@as(u32, 16))) & @as(u32, 255))) / @as(f64, 255.0);
    b.* = @as(f64, @floatFromInt((color >> @intCast(@as(u32, 8))) & @as(u32, 255))) / @as(f64, 255.0);
    a.* = @as(f64, @floatFromInt(color & @as(u32, 255))) / @as(f64, 255.0);
}

pub fn acwm_launch_str_eq(arg_a: [*c]const u8, arg_b: [*c]const u8) callconv(.c) bool {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    if (!(a != null) or !(b != null)) return false;
    return strcmp(a, b) == @as(c_int, 0);
}

pub fn acwm_launch_str_ieq(arg_a: [*c]const u8, arg_b: [*c]const u8) callconv(.c) bool {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    if (!(a != null) or !(b != null)) return false;
    while ((@as(c_int, a.*) != 0) and (@as(c_int, b.*) != 0)) {
        var ca: c_int = tolower(@as(u8, a.*));
        _ = &ca;
        var cb: c_int = tolower(@as(u8, b.*));
        _ = &cb;
        if (ca != cb) return false;
        a += 1;
        b += 1;
    }
    return (@as(c_int, a.*) == @as(c_int, '\x00')) and (@as(c_int, b.*) == @as(c_int, '\x00'));
}

pub fn acwm_launch_slug(arg_text: [*c]const u8) callconv(.c) [*c]u8 {
    var text = arg_text;
    _ = &text;
    if (!(text != null)) return null;
    var len: usize = strlen(text);
    _ = &len;
    var out: [*c]u8 = @ptrCast(@alignCast(malloc(len +% @as(usize, 1))));
    _ = &out;
    if (!(out != null)) return null;
    var o: usize = 0;
    _ = &o;
    {
        var i: usize = 0;
        _ = &i;
        while (i < len) : (i +%= 1) {
            var c: u8 = text[i];
            _ = &c;
            if (((@as(c_int, c) == @as(c_int, '_')) or (@as(c_int, c) == @as(c_int, ' '))) or (@as(c_int, c) == @as(c_int, '.'))) {
                c = '-';
            } else {
                c = @bitCast(@as(i8, @truncate(tolower(c))));
            }
            out[
                blk: {
                    const ref = &o;
                    const tmp = ref.*;
                    ref.* +%= 1;
                    break :blk tmp;
                }
            ] = @truncate(c);
        }
    }
    out[o] = '\x00';
    return out;
}

pub fn acwm_launch_slug_eq(arg_a: [*c]const u8, arg_b: [*c]const u8) callconv(.c) bool {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    if (!(a != null) or !(b != null)) return false;
    var sa: [*c]u8 = acwm_launch_slug(a);
    _ = &sa;
    var sb: [*c]u8 = acwm_launch_slug(b);
    _ = &sb;
    var eq: bool = ((sa != null) and (sb != null)) and (strcmp(sa, sb) == @as(c_int, 0));
    _ = &eq;
    free(@ptrCast(@alignCast(sa)));
    free(@ptrCast(@alignCast(sb)));
    return eq;
}

pub fn strrchr_n(arg_s: [*c]const u8, arg_c: c_int) callconv(.c) [*c]const u8 {
    var s = arg_s;
    _ = &s;
    var c = arg_c;
    _ = &c;
    return @as([*c]const u8, @ptrCast(@alignCast(strrchr(s, c))));
}

pub fn acwm_launch_push_unique(arg_dirs: [*c][*c][*c]u8, arg_count: [*c]usize, arg_path: [*c]const u8) callconv(.c) void {
    var dirs = arg_dirs;
    _ = &dirs;
    var count = arg_count;
    _ = &count;
    var path = arg_path;
    _ = &path;
    if (!(path != null) or !(@as(c_int, path[@as(c_int, 0)]) != 0)) return;
    {
        var i: usize = 0;
        _ = &i;
        while (i < count.*) : (i +%= 1) if (acwm_launch_str_eq(dirs.*[i], path)) return;
    }
    var next: [*c][*c]u8 = @ptrCast(@alignCast(realloc(@ptrCast(@alignCast(dirs.*)), (count.* +% @as(usize, 1)) *% @sizeOf(@TypeOf(dirs.*.*)))));
    _ = &next;
    if (!(next != null)) return;
    dirs.* = next;
    var copy: [*c]u8 = strdup(path);
    _ = &copy;
    if (!(copy != null)) return;
    dirs.*[
        blk: {
            const ref = &count.*;
            const tmp = ref.*;
            ref.* +%= 1;
            break :blk tmp;
        }
    ] = copy;
}

pub fn acwm_launch_path_is_file(arg_path: [*c]const u8) callconv(.c) bool {
    var path = arg_path;
    _ = &path;
    var st: struct_stat = undefined;
    _ = &st;
    if (!(path != null) or !(@as(c_int, path[@as(c_int, 0)]) != 0)) return false;
    return (stat(path, &st) == @as(c_int, 0)) and ((st.st_mode & @as(__mode_t, __S_IFMT)) == @as(__mode_t, @bitCast(@as(c_int, __S_IFREG))));
}

fn acwm_launch_try_exec_ok(arg_tryexec: [*c]const u8) bool {
    if (arg_tryexec == null or arg_tryexec[0] == 0) return true;
    const name = std.mem.span(arg_tryexec);
    if (std.mem.indexOfScalar(u8, name, '/') != null) {
        return acwm_launch_path_is_file(arg_tryexec) and c_.access(arg_tryexec, c_.X_OK) == 0;
    }
    // Desktop Entry spec: a bare TryExec name is resolved in $PATH, not
    // relative to the launcher's working directory.
    const path_env = getenv("PATH");
    const search_path = if (path_env != null and path_env[0] != 0)
        std.mem.span(path_env)
    else
        "/usr/local/bin:/usr/bin:/bin";
    var it = std.mem.splitScalar(u8, search_path, ':');
    while (it.next()) |dir| {
        var buf: [4096]u8 = undefined;
        const candidate = std.fmt.bufPrint(&buf, "{s}/{s}", .{
            if (dir.len == 0) "." else dir,
            name,
        }) catch continue;
        if (candidate.len >= buf.len) continue;
        buf[candidate.len] = 0;
        const cpath: [*c]const u8 = @ptrCast(&buf);
        if (acwm_launch_path_is_file(cpath) and c_.access(cpath, c_.X_OK) == 0)
            return true;
    }
    return false;
}

pub fn acwm_launch_has_id(arg_e: [*c]const struct_acwm_launch_entry, arg_id: [*c]const u8) callconv(.c) bool {
    var e = arg_e;
    _ = &e;
    var id = arg_id;
    _ = &id;
    if ((!(e != null) or !(id != null)) or (@as(c_int, id[@as(c_int, 0)]) == @as(c_int, '\x00'))) return false;
    {
        var i: usize = 0;
        _ = &i;
        while (i < e.*.ids_len) : (i +%= 1) {
            if (acwm_launch_str_ieq(e.*.ids[i], id)) return true;
            if (acwm_launch_slug_eq(e.*.ids[i], id)) return true;
        }
    }
    return false;
}

pub fn acwm_launch_add_id(arg_e: [*c]struct_acwm_launch_entry, arg_id: [*c]const u8) callconv(.c) void {
    var e = arg_e;
    _ = &e;
    var id = arg_id;
    _ = &id;
    if ((!(e != null) or !(id != null)) or (@as(c_int, id[@as(c_int, 0)]) == @as(c_int, '\x00'))) return;
    if (acwm_launch_has_id(e, id)) return;
    var next: [*c][*c]u8 = @ptrCast(@alignCast(realloc(@ptrCast(@alignCast(e.*.ids)), (e.*.ids_len +% @as(usize, 1)) *% @sizeOf(@TypeOf(e.*.ids.*)))));
    _ = &next;
    if (!(next != null)) return;
    e.*.ids = next;
    var copy: [*c]u8 = strdup(id);
    _ = &copy;
    if (!(copy != null)) return;
    e.*.ids[
        blk: {
            const ref = &e.*.ids_len;
            const tmp = ref.*;
            ref.* +%= 1;
            break :blk tmp;
        }
    ] = copy;
}

pub fn acwm_launch_entry_dup(arg_entries: [*c][*c]struct_acwm_launch_entry, arg_to: usize, arg_exec: [*c]const u8, arg_name: [*c]const u8) callconv(.c) bool {
    var entries = arg_entries;
    _ = &entries;
    var to = arg_to;
    _ = &to;
    var exec = arg_exec;
    _ = &exec;
    var name = arg_name;
    _ = &name;
    {
        var i: usize = 0;
        _ = &i;
        while (i < to) : (i +%= 1) {
            if (entries[i].*.is_window) continue;
            if (((exec != null) and (@as(c_int, exec[@as(c_int, 0)]) != 0)) and acwm_launch_str_eq(entries[i].*.exec, exec)) return true;
            if (((name != null) and (@as(c_int, name[@as(c_int, 0)]) != 0)) and acwm_launch_str_ieq(entries[i].*.name, name)) return true;
        }
    }
    return false;
}

pub fn acwm_launch_entry_new() callconv(.c) [*c]struct_acwm_launch_entry {
    var e: [*c]struct_acwm_launch_entry = undefined;
    e = @ptrCast(@alignCast(calloc(1, @sizeOf(@TypeOf(e.*)))));
    _ = &e;
    if (!(e != null)) return null;
    var next: [*c][*c]struct_acwm_launch_entry = @ptrCast(@alignCast(realloc(@ptrCast(@alignCast(m.entries)), (m.entries_len +% @as(usize, 1)) *% @sizeOf(@TypeOf(m.entries.*)))));
    _ = &next;
    if (!(next != null)) {
        free(@ptrCast(@alignCast(e)));
        return null;
    }
    m.entries = next;
    m.entries[
        blk: {
            const ref = &m.entries_len;
            const tmp = ref.*;
            ref.* +%= 1;
            break :blk tmp;
        }
    ] = e;
    return e;
}

pub fn acwm_launch_desktop_group_filter(arg_value: [*c]const u8) callconv(.c) bool {
    var value = arg_value;
    _ = &value;
    var current: [*c]const u8 = getenv("XDG_CURRENT_DESKTOP");
    _ = &current;
    if (!(current != null) or !(@as(c_int, current[@as(c_int, 0)]) != 0)) {
        current = "acwm";
    }
    var values: [*c]u8 = strdup(value);
    _ = &values;
    if (!(values != null)) return false;
    var hit: bool = false;
    _ = &hit;
    var save: [*c]u8 = null;
    _ = &save;
    {
        var tok: [*c]u8 = strtok_r(values, ";", &save);
        _ = &tok;
        while (tok != null) : (tok = strtok_r(null, ";", &save)) {
            if (acwm_launch_str_ieq(tok, "acwm") or acwm_launch_str_ieq(tok, current)) {
                hit = true;
                break;
            }
        }
    }
    free(@ptrCast(@alignCast(values)));
    return hit;
}

pub fn acwm_launch_data_roots(arg_count_out: [*c]usize) callconv(.c) [*c][*c]u8 {
    var count_out = arg_count_out;
    _ = &count_out;
    var dirs: [*c][*c]u8 = null;
    _ = &dirs;
    var count: usize = 0;
    _ = &count;
    var home: [*c]const u8 = getenv("HOME");
    _ = &home;
    var xdg_data_home: [*c]const u8 = getenv("XDG_DATA_HOME");
    _ = &xdg_data_home;
    var xdg_data_dirs: [*c]const u8 = getenv("XDG_DATA_DIRS");
    _ = &xdg_data_dirs;
    var buffer: [4096]u8 = undefined;
    _ = &buffer;
    if ((xdg_data_home != null) and (@as(c_int, xdg_data_home[@as(c_int, 0)]) != 0)) {
        acwm_launch_push_unique(&dirs, &count, xdg_data_home);
    } else if (home != null) {
        _ = snprintf(@ptrCast(@alignCast(&buffer)), @sizeOf(@TypeOf(buffer)), "%s/.local/share", home);
        acwm_launch_push_unique(&dirs, &count, @ptrCast(@alignCast(&buffer)));
    }
    if ((xdg_data_dirs != null) and (@as(c_int, xdg_data_dirs[@as(c_int, 0)]) != 0)) {
        var copy: [*c]u8 = strdup(xdg_data_dirs);
        _ = &copy;
        if (copy != null) {
            var save: [*c]u8 = null;
            _ = &save;
            {
                var tok: [*c]u8 = strtok_r(copy, ":", &save);
                _ = &tok;
                while (tok != null) : (tok = strtok_r(null, ":", &save)) {
                    acwm_launch_push_unique(&dirs, &count, tok);
                }
            }
            free(@ptrCast(@alignCast(copy)));
        }
    } else {
        acwm_launch_push_unique(&dirs, &count, "/usr/local/share");
        acwm_launch_push_unique(&dirs, &count, "/usr/share");
    }
    if (home != null) {
        _ = snprintf(@ptrCast(@alignCast(&buffer)), @sizeOf(@TypeOf(buffer)), "%s/.nix-profile/share", home);
        acwm_launch_push_unique(&dirs, &count, @ptrCast(@alignCast(&buffer)));
        var user: [*c]const u8 = getenv("USER");
        _ = &user;
        if ((user != null) and (@as(c_int, user[@as(c_int, 0)]) != 0)) {
            _ = snprintf(@ptrCast(@alignCast(&buffer)), @sizeOf(@TypeOf(buffer)), "/etc/profiles/per-user/%s/share", user);
            acwm_launch_push_unique(&dirs, &count, @ptrCast(@alignCast(&buffer)));
        }
        _ = snprintf(@ptrCast(@alignCast(&buffer)), @sizeOf(@TypeOf(buffer)), "%s/.local/share/flatpak/exports/share", home);
        acwm_launch_push_unique(&dirs, &count, @ptrCast(@alignCast(&buffer)));
    }
    acwm_launch_push_unique(&dirs, &count, "/run/current-system/sw/share");
    acwm_launch_push_unique(&dirs, &count, "/nix/var/nix/profiles/default/share");
    acwm_launch_push_unique(&dirs, &count, "/var/lib/flatpak/exports/share");
    count_out.* = count;
    return dirs;
}

pub fn acwm_launch_idle() callconv(.c) void {}

pub fn acwm_launch_load_desktops() callconv(.c) void {
    var roots_count: usize = 0;
    _ = &roots_count;
    var roots: [*c][*c]u8 = acwm_launch_data_roots(&roots_count);
    _ = &roots;
    {
        var i: usize = 0;
        _ = &i;
        while (i < roots_count) : (i +%= 1) {
            var len: usize = (strlen(roots[i]) +% strlen("/applications")) +% @as(usize, 1);
            _ = &len;
            var full: [*c]u8 = @ptrCast(@alignCast(malloc(len)));
            _ = &full;
            if (!(full != null)) continue;
            _ = snprintf(full, len, "%s/applications", roots[i]);
            var dir: ?*DIR = opendir(full);
            _ = &dir;
            if (dir != null) {
                var de: [*c]struct_dirent = undefined;
                _ = &de;
                while ((blk: {
                    const tmp = readdir(dir);
                    de = tmp;
                    break :blk tmp;
                }) != null) {
                    var n: usize = strlen(@ptrCast(@alignCast(&de.*.d_name)));
                    _ = &n;
                    if ((n <= @as(usize, 8)) or (strcmp((@as([*c]u8, @ptrCast(@alignCast(&de.*.d_name))) + n) - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 8))))), ".desktop") != @as(c_int, 0))) continue;
                    var path_len: usize = (strlen(full) +% n) +% @as(usize, 2);
                    _ = &path_len;
                    var path: [*c]u8 = @ptrCast(@alignCast(malloc(path_len)));
                    _ = &path;
                    _ = snprintf(path, path_len, "%s/%s", full, @as([*c]u8, @ptrCast(@alignCast(&de.*.d_name))));
                    acwm_launch_load_desktop_file(path);
                    free(@ptrCast(@alignCast(path)));
                }
                _ = closedir(dir);
            }
            free(@ptrCast(@alignCast(full)));
        }
    }
    {
        var i: usize = 0;
        _ = &i;
        while (i < roots_count) : (i +%= 1) {
            free(@ptrCast(@alignCast(roots[i])));
        }
    }
    free(@ptrCast(@alignCast(roots)));
}

pub fn acwm_launch_load_appimages() callconv(.c) void {
    var home: [*c]const u8 = getenv("HOME");
    _ = &home;
    var spec: [*c]const u8 = getenv("ACWM_LAUNCH_APPIMAGE_DIRS");
    _ = &spec;
    var dirs_buffer: [4096]u8 = undefined;
    _ = &dirs_buffer;
    if ((spec != null) and (@as(c_int, spec[@as(c_int, 0)]) != 0)) {
        _ = snprintf(@ptrCast(@alignCast(&dirs_buffer)), @sizeOf(@TypeOf(dirs_buffer)), "%s", spec);
    } else if (home != null) {
        _ = snprintf(@ptrCast(@alignCast(&dirs_buffer)), @sizeOf(@TypeOf(dirs_buffer)), "%s/Applications", home);
    } else {
        return;
    }
    var copy: [*c]u8 = strdup(@ptrCast(@alignCast(&dirs_buffer)));
    _ = &copy;
    if (!(copy != null)) return;
    var save: [*c]u8 = null;
    _ = &save;
    {
        var tok: [*c]u8 = strtok_r(copy, ":", &save);
        _ = &tok;
        while (tok != null) : (tok = strtok_r(null, ":", &save)) {
            var dir: ?*DIR = opendir(tok);
            _ = &dir;
            if (!(dir != null)) continue;
            var de: [*c]struct_dirent = undefined;
            _ = &de;
            while ((blk: {
                const tmp = readdir(dir);
                de = tmp;
                break :blk tmp;
            }) != null) {
                var n: usize = strlen(@ptrCast(@alignCast(&de.*.d_name)));
                _ = &n;
                var is_image: bool = false;
                _ = &is_image;
                if ((n > @as(usize, 9)) and (strcmp((@as([*c]u8, @ptrCast(@alignCast(&de.*.d_name))) + n) - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 9))))), ".AppImage") == @as(c_int, 0))) {
                    is_image = true;
                } else if ((n > @as(usize, 9)) and (strcmp((@as([*c]u8, @ptrCast(@alignCast(&de.*.d_name))) + n) - @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 9))))), ".appimage") == @as(c_int, 0))) {
                    is_image = true;
                }
                if (!is_image) continue;
                var path_len: usize = (strlen(tok) +% n) +% @as(usize, 2);
                _ = &path_len;
                var path: [*c]u8 = @ptrCast(@alignCast(malloc(path_len)));
                _ = &path;
                if (!(path != null)) continue;
                _ = snprintf(path, path_len, "%s/%s", tok, @as([*c]u8, @ptrCast(@alignCast(&de.*.d_name))));
                var name: [*c]u8 = strdup(@ptrCast(@alignCast(&de.*.d_name)));
                _ = &name;
                var dot: [*c]u8 = strrchr(name, '.');
                _ = &dot;
                if (dot != null) {
                    dot.* = '\x00';
                }
                if (acwm_launch_entry_dup(m.entries, m.entries_len, path, name)) {
                    free(@ptrCast(@alignCast(path)));
                    free(@ptrCast(@alignCast(name)));
                    continue;
                }
                var e: [*c]struct_acwm_launch_entry = acwm_launch_entry_new();
                _ = &e;
                if (!(e != null)) {
                    free(@ptrCast(@alignCast(path)));
                    free(@ptrCast(@alignCast(name)));
                    continue;
                }
                e.*.name = name;
                e.*.desc = strdup("AppImage");
                e.*.exec = path;
                e.*.is_appimage = true;
                acwm_launch_add_id(e, name);
                acwm_launch_add_id(e, @ptrCast(@alignCast(&de.*.d_name)));
            }
            _ = closedir(dir);
        }
    }
    free(@ptrCast(@alignCast(copy)));
}

pub fn acwm_launch_entry_cmp(arg_a: ?*const anyopaque, arg_b: ?*const anyopaque) callconv(.c) c_int {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var ea: [*c]const struct_acwm_launch_entry = @as([*c]const [*c]const struct_acwm_launch_entry, @ptrCast(@alignCast(a))).*;
    _ = &ea;
    var eb: [*c]const struct_acwm_launch_entry = @as([*c]const [*c]const struct_acwm_launch_entry, @ptrCast(@alignCast(b))).*;
    _ = &eb;
    if (@as(c_int, @intFromBool(ea.*.running)) != @as(c_int, @intFromBool(eb.*.running))) return if (ea.*.running) -@as(c_int, 1) else @as(c_int, 1);
    if (!(ea.*.name != null) or !(eb.*.name != null)) return 0;
    {
        var x: [*c]const u8 = ea.*.name;
        _ = &x;
        var y: [*c]const u8 = eb.*.name;
        _ = &y;
        while (true) : ({
            x += 1;
            y += 1;
        }) {
            var cx: c_int = tolower(@as(u8, x.*));
            _ = &cx;
            var cy: c_int = tolower(@as(u8, y.*));
            _ = &cy;
            if (cx != cy) return cx - cy;
            if (cx == @as(c_int, '\x00')) break;
        }
    }
    return 0;
}

pub fn acwm_launch_icon_dirs_ready(arg_dirs: [*c][*c][*c]u8, arg_count: [*c]usize) callconv(.c) void {
    var dirs = arg_dirs;
    _ = &dirs;
    var count = arg_count;
    _ = &count;
    var roots_count: usize = 0;
    _ = &roots_count;
    var roots: [*c][*c]u8 = acwm_launch_data_roots(&roots_count);
    _ = &roots;
    var buffer: [4096]u8 = undefined;
    _ = &buffer;
    {
        var i: usize = 0;
        _ = &i;
        while (i < roots_count) : (i +%= 1) {
            _ = snprintf(@ptrCast(@alignCast(&buffer)), @sizeOf(@TypeOf(buffer)), "%s/icons", roots[i]);
            acwm_launch_push_unique(dirs, count, @ptrCast(@alignCast(&buffer)));
            free(@ptrCast(@alignCast(roots[i])));
        }
    }
    free(@ptrCast(@alignCast(roots)));
    acwm_launch_push_unique(dirs, count, "/usr/share/pixmaps");
    acwm_launch_push_unique(dirs, count, "/usr/local/share/pixmaps");
}

pub fn acwm_launch_icon_path(arg_icon: [*c]const u8) callconv(.c) [*c]u8 {
    var icon = arg_icon;
    _ = &icon;
    if (!(icon != null) or (@as(c_int, icon[@as(c_int, 0)]) == @as(c_int, '\x00'))) return null;
    if ((@as(c_int, icon[@as(c_int, 0)]) == @as(c_int, '/')) and acwm_launch_path_is_file(icon)) return strdup(icon);
    const static_local_dirs = struct {
        var dirs: [*c][*c]u8 = null;
    };
    _ = &static_local_dirs;
    const static_local_dirs_count = struct {
        var dirs_count: usize = 0;
    };
    _ = &static_local_dirs_count;
    const static_local_ready = struct {
        var ready: bool = false;
    };
    _ = &static_local_ready;
    if (!static_local_ready.ready) {
        acwm_launch_icon_dirs_ready(&static_local_dirs.dirs, &static_local_dirs_count.dirs_count);
        static_local_ready.ready = true;
    }
    var theme: [*c]const u8 = getenv("ACWM_LAUNCH_ICON_THEME");
    _ = &theme;
    if (!(theme != null) or !(@as(c_int, theme[@as(c_int, 0)]) != 0)) {
        theme = "hicolor";
    }
    const static_local_sizes = struct {
        var sizes: [7][*c]const u8 = [7][*c]const u8{
            "scalable",
            "512x512",
            "256x256",
            "128x128",
            "96x96",
            "64x64",
            "48x48",
        };
    };
    _ = &static_local_sizes;
    const static_local_cats = struct {
        var cats: [2][*c]const u8 = [2][*c]const u8{
            "apps",
            "",
        };
    };
    _ = &static_local_cats;
    const static_local_exts = struct {
        var exts: [6][*c]const u8 = [6][*c]const u8{
            "",
            ".png",
            ".svg",
            ".xpm",
            ".jpg",
            ".jpeg",
        };
    };
    _ = &static_local_exts;
    var themes: [2][*c]const u8 = [2][*c]const u8{
        theme,
        "hicolor",
    };
    _ = &themes;
    var path: [4096]u8 = undefined;
    _ = &path;
    {
        var t: usize = 0;
        _ = &t;
        while (t < @as(usize, 2)) : (t +%= 1) {
            if ((t == @as(usize, 1)) and (strcmp(themes[@as(c_int, 0)], themes[@as(c_int, 1)]) == @as(c_int, 0))) continue;
            {
                var d: usize = 0;
                _ = &d;
                while (d < static_local_dirs_count.dirs_count) : (d +%= 1) {
                    {
                        var s: usize = 0;
                        _ = &s;
                        while (s < (@sizeOf(@TypeOf(static_local_sizes.sizes)) / @sizeOf(@TypeOf(static_local_sizes.sizes[@as(c_int, 0)])))) : (s +%= 1) {
                            {
                                var c: usize = 0;
                                _ = &c;
                                while (c < (@sizeOf(@TypeOf(static_local_cats.cats)) / @sizeOf(@TypeOf(static_local_cats.cats[@as(c_int, 0)])))) : (c +%= 1) {
                                    {
                                        var x: usize = 0;
                                        _ = &x;
                                        while (x < (@sizeOf(@TypeOf(static_local_exts.exts)) / @sizeOf(@TypeOf(static_local_exts.exts[@as(c_int, 0)])))) : (x +%= 1) {
                                            var n: c_int = snprintf(@ptrCast(@alignCast(&path)), @sizeOf(@TypeOf(path)), "%s/%s/%s/%s%s%s%s", static_local_dirs.dirs[d], themes[t], static_local_sizes.sizes[s], if (static_local_cats.cats[c][@as(c_int, 0)] != 0) static_local_cats.cats[c] else @as([*c]const u8, @ptrCast(@alignCast(@as([*c]const u8, "")))), if (static_local_cats.cats[c][@as(c_int, 0)] != 0) @as([*c]const u8, "/") else @as([*c]const u8, ""), icon, static_local_exts.exts[x]);
                                            _ = &n;
                                            _ = &n;
                                            if (acwm_launch_path_is_file(@ptrCast(@alignCast(&path)))) return strdup(@ptrCast(@alignCast(&path)));
                                        }
                                    }
                                }
                            }
                        }
                    }
                    {
                        var x: usize = 0;
                        _ = &x;
                        while (x < (@sizeOf(@TypeOf(static_local_exts.exts)) / @sizeOf(@TypeOf(static_local_exts.exts[@as(c_int, 0)])))) : (x +%= 1) {
                            _ = snprintf(@ptrCast(@alignCast(&path)), @sizeOf(@TypeOf(path)), "%s/%s%s", static_local_dirs.dirs[d], icon, static_local_exts.exts[x]);
                            if (acwm_launch_path_is_file(@ptrCast(@alignCast(&path)))) return strdup(@ptrCast(@alignCast(&path)));
                        }
                    }
                }
            }
        }
    }
    return null;
}

pub fn acwm_launch_icon_surface(arg_e: [*c]struct_acwm_launch_entry, arg_px: c_int) callconv(.c) ?*cairo_surface_t {
    var e = arg_e;
    _ = &e;
    var px = arg_px;
    _ = &px;
    if (e.*.icon_surface != null) return e.*.icon_surface;
    var path: [*c]u8 = acwm_launch_icon_path(e.*.icon);
    _ = &path;
    if ((!(path != null) and (e.*.exec != null)) and !e.*.is_window) {
        var base: [*c]const u8 = strrchr_n(e.*.exec, '/');
        _ = &base;
        base = if (base != null) base + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))) else @as([*c]const u8, @ptrCast(@alignCast(e.*.exec)));
        var dot: [*c]const u8 = strrchr_n(base, '.');
        _ = &dot;
        var len: usize = if (dot != null) @as(usize, @bitCast(@as(c_long, @divExact(@as(c_long, @bitCast(@intFromPtr(dot) -% @intFromPtr(base))), @sizeOf(u8))))) else strlen(base);
        _ = &len;
        var stem: [*c]u8 = strndup(base, len);
        _ = &stem;
        if (stem != null) {
            path = acwm_launch_icon_path(stem);
            free(@ptrCast(@alignCast(stem)));
        }
    }
    if (!(path != null)) {
        e.*.icon_surface = null;
        return null;
    }
    var pixbuf: ?*GdkPixbuf = gdk_pixbuf_new_from_file_at_size(path, px, px, null);
    _ = &pixbuf;
    if (!(pixbuf != null)) {
        free(@ptrCast(@alignCast(path)));
        e.*.icon_surface = null;
        return null;
    }
    var width: c_int = gdk_pixbuf_get_width(pixbuf);
    _ = &width;
    var height: c_int = gdk_pixbuf_get_height(pixbuf);
    _ = &height;
    var channels: c_int = gdk_pixbuf_get_n_channels(pixbuf);
    _ = &channels;
    var rowstride: c_int = gdk_pixbuf_get_rowstride(pixbuf);
    _ = &rowstride;
    var pixels: [*c]const guchar = gdk_pixbuf_get_pixels(pixbuf);
    _ = &pixels;
    var surface: ?*cairo_surface_t = cairo_image_surface_create(CAIRO_FORMAT_ARGB32, width, height);
    _ = &surface;
    if (cairo_surface_status(surface) != @as(cairo_status_t, CAIRO_STATUS_SUCCESS)) {
        g_object_unref(@ptrCast(@alignCast(pixbuf)));
        free(@ptrCast(@alignCast(path)));
        return null;
    }
    if ((width <= @as(c_int, 0)) or (height <= @as(c_int, 0))) {
        g_object_unref(@ptrCast(@alignCast(pixbuf)));
        free(@ptrCast(@alignCast(path)));
        cairo_surface_destroy(surface);
        e.*.icon_surface = null;
        return null;
    }
    var target: [*c]u8 = cairo_image_surface_get_data(surface);
    _ = &target;
    var target_stride: c_int = cairo_image_surface_get_stride(surface);
    _ = &target_stride;
    {
        var y: c_int = 0;
        _ = &y;
        while (y < height) : (y += 1) {
            var src: [*c]const guchar = pixels + @as(usize, @bitCast(@as(isize, @intCast(y * rowstride))));
            _ = &src;
            var dst: [*c]u32 = @ptrCast(@alignCast(target + @as(usize, @bitCast(@as(isize, @intCast(y * target_stride))))));
            _ = &dst;
            {
                var x: c_int = 0;
                _ = &x;
                while (x < width) : (x += 1) {
                    var p: [*c]const guchar = src + @as(usize, @bitCast(@as(isize, @intCast(x * channels))));
                    _ = &p;
                    var blue: guchar = p[@as(c_int, 0)];
                    _ = &blue;
                    var green: guchar = p[@as(c_int, 1)];
                    _ = &green;
                    var red: guchar = p[@as(c_int, 2)];
                    _ = &red;
                    var alpha: guchar = @bitCast(@as(i8, @truncate(if (channels == @as(c_int, 4)) @as(c_int, p[@as(c_int, 3)]) else @as(c_int, 255))));
                    _ = &alpha;
                    var rmul: u32 = (@as(u32, red) *% @as(u32, @bitCast(@as(c_int, @as(c_int, alpha))))) / @as(u32, 255);
                    _ = &rmul;
                    var gmul: u32 = (@as(u32, green) *% @as(u32, @bitCast(@as(c_int, @as(c_int, alpha))))) / @as(u32, 255);
                    _ = &gmul;
                    var bmul: u32 = (@as(u32, blue) *% @as(u32, @bitCast(@as(c_int, @as(c_int, alpha))))) / @as(u32, 255);
                    _ = &bmul;
                    dst[@bitCast(@as(isize, @intCast(x)))] = (((@as(u32, alpha) << @intCast(@as(u32, 24))) | (rmul << @intCast(@as(u32, 16)))) | (gmul << @intCast(@as(u32, 8)))) | bmul;
                }
            }
        }
    }
    cairo_surface_mark_dirty(surface);
    g_object_unref(@ptrCast(@alignCast(pixbuf)));
    free(@ptrCast(@alignCast(path)));
    e.*.icon_surface = surface;
    return surface;
}

pub fn acwm_launch_exec_first_token(arg_e: [*c]const struct_acwm_launch_entry) callconv(.c) [*c]u8 {
    var e = arg_e;
    _ = &e;
    if (!(e.*.exec != null) or !(@as(c_int, e.*.exec[@as(c_int, 0)]) != 0)) return null;
    var start: [*c]const u8 = e.*.exec;
    _ = &start;
    var end: [*c]const u8 = start;
    _ = &end;
    while (((@as(c_int, end.*) != 0) and (@as(c_int, end.*) != @as(c_int, ' '))) and (@as(c_int, end.*) != @as(c_int, '\t'))) {
        end += 1;
    }
    var len: usize = @bitCast(@as(c_long, @divExact(@as(c_long, @bitCast(@intFromPtr(end) -% @intFromPtr(start))), @sizeOf(u8))));
    _ = &len;
    if (len == @as(usize, 0)) return null;
    var first: [*c]u8 = strndup(start, len);
    _ = &first;
    if (!(first != null)) return null;
    var slash: [*c]const u8 = strrchr_n(first, '/');
    _ = &slash;
    if (slash != null) {
        var base: [*c]u8 = strdup(slash + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))));
        _ = &base;
        free(@ptrCast(@alignCast(first)));
        first = base;
    }
    return first;
}

pub fn acwm_launch_score(arg_query: [*c]const u8, arg_hay: [*c]const u8) callconv(.c) i32 {
    var query = arg_query;
    _ = &query;
    var hay = arg_hay;
    _ = &hay;
    if (!(query != null) or (@as(c_int, query[@as(c_int, 0)]) == @as(c_int, '\x00'))) return 0;
    if (!(hay != null) or (@as(c_int, hay[@as(c_int, 0)]) == @as(c_int, '\x00'))) return -@as(c_int, 1);
    var qlen: usize = strlen(query);
    _ = &qlen;
    var hlen: usize = strlen(hay);
    _ = &hlen;
    var score: i32 = 0;
    _ = &score;
    var matched: u32 = 0;
    _ = &matched;
    var hi: usize = 0;
    _ = &hi;
    var last: usize = 0;
    _ = &last;
    {
        var qi: usize = 0;
        _ = &qi;
        while (qi < qlen) : (qi +%= 1) {
            while ((qi < qlen) and (@as(c_int, @as(u8, query[qi])) == @as(c_int, ' '))) {
                qi +%= 1;
            }
            if (qi >= qlen) continue;
            var qc: c_int = tolower(@as(u8, query[qi]));
            _ = &qc;
            var found: bool = false;
            _ = &found;
            while (hi < hlen) : (hi +%= 1) {
                var hc: c_int = tolower(@as(u8, hay[hi]));
                _ = &hc;
                if (hc != qc) continue;
                if ((matched > @as(u32, 0)) and (hi == (last +% @as(usize, 1)))) {
                    score += 10;
                }
                if ((((hi == @as(usize, 0)) or (@as(c_int, hay[hi -% @as(usize, 1)]) == @as(c_int, '-'))) or (@as(c_int, hay[hi -% @as(usize, 1)]) == @as(c_int, '_'))) or (@as(c_int, hay[hi -% @as(usize, 1)]) == @as(c_int, ' '))) {
                    score += 12;
                }
                if ((matched == @as(u32, 0)) and (hi == @as(usize, 0))) {
                    score += 8;
                }
                if ((matched > @as(u32, 0)) and (hi > last)) {
                    score -= @as(i32, @bitCast(@as(c_uint, @truncate(hi -% last)))) - @as(c_int, 1);
                }
                last = hi;
                hi +%= 1;
                matched +%= 1;
                found = true;
                break;
            }
            if (!found) return -@as(c_int, 1);
        }
    }
    if (matched == @as(u32, 0)) return -@as(c_int, 1);
    return score + @as(i32, @bitCast(@as(c_uint, @truncate(matched))));
}

pub fn acwm_launch_refilter() callconv(.c) void {
    var next: [*c]usize = null;
    _ = &next;
    var len: usize = 0;
    _ = &len;
    if (m.input_len == @as(usize, 0)) {
        next = @ptrCast(@alignCast(malloc((if (m.entries_len != 0) m.entries_len else @as(usize, 1)) *% @sizeOf(@TypeOf(next.*)))));
        if (next != null) {
            {
                var i: usize = 0;
                _ = &i;
                while (i < m.entries_len) : (i +%= 1) {
                    next[
                        blk: {
                            const ref = &len;
                            const tmp = ref.*;
                            ref.* +%= 1;
                            break :blk tmp;
                        }
                    ] = i;
                }
            }
        }
    } else {
        const struct_scored_entry = extern struct {
            index: usize = 0,
            score: i32 = 0,
        };
        _ = &struct_scored_entry;
        var scored: [*c]struct_scored_entry = undefined;
        scored = @ptrCast(@alignCast(malloc((if (m.entries_len != 0) m.entries_len else @as(usize, 1)) *% @sizeOf(@TypeOf(scored.*)))));
        _ = &scored;
        var n: usize = 0;
        _ = &n;
        if (scored != null) {
            {
                var i: usize = 0;
                _ = &i;
                while (i < m.entries_len) : (i +%= 1) {
                    var e: [*c]const struct_acwm_launch_entry = m.entries[i];
                    _ = &e;
                    if (e.*.is_window and !e.*.running) continue;
                    var best: i32 = acwm_launch_score(@ptrCast(@alignCast(&m.input)), e.*.name);
                    _ = &best;
                    if (((best < @as(c_int, 0)) and (e.*.desc != null)) and (@as(c_int, e.*.desc[@as(c_int, 0)]) != 0)) {
                        var s: i32 = acwm_launch_score(@ptrCast(@alignCast(&m.input)), e.*.desc);
                        _ = &s;
                        if (s >= @as(c_int, 0)) {
                            best = @divTrunc(s, @as(c_int, 2)) - @as(c_int, 4);
                        }
                    }
                    if (best < @as(c_int, 0)) {
                        var first: [*c]u8 = acwm_launch_exec_first_token(e);
                        _ = &first;
                        if (first != null) {
                            var s: i32 = acwm_launch_score(@ptrCast(@alignCast(&m.input)), first);
                            _ = &s;
                            if (s >= @as(c_int, 0)) {
                                best = @divTrunc(s, @as(c_int, 2)) - @as(c_int, 4);
                            }
                            free(@ptrCast(@alignCast(first)));
                        }
                    }
                    if (best >= @as(c_int, 0)) {
                        scored[n].index = i;
                        scored[n].score = best;
                        n +%= 1;
                    }
                }
            }
            {
                var i: usize = 1;
                _ = &i;
                while (i < n) : (i +%= 1) {
                    var tmp: struct_scored_entry = scored[i];
                    _ = &tmp;
                    var j: usize = i;
                    _ = &j;
                    while ((j > @as(usize, 0)) and (scored[j -% @as(usize, 1)].score < tmp.score)) {
                        scored[j] = scored[j -% @as(usize, 1)];
                        j -%= 1;
                    }
                    scored[j] = tmp;
                }
            }
            next = @ptrCast(@alignCast(malloc((if (n != 0) n else @as(usize, 1)) *% @sizeOf(@TypeOf(next.*)))));
            if (next != null) {
                {
                    var i: usize = 0;
                    _ = &i;
                    while (i < n) : (i +%= 1) {
                        next[
                            blk: {
                                const ref = &len;
                                const tmp = ref.*;
                                ref.* +%= 1;
                                break :blk tmp;
                            }
                        ] = scored[i].index;
                    }
                }
            }
            free(@ptrCast(@alignCast(scored)));
        }
    }
    free(@ptrCast(@alignCast(m.filtered)));
    m.filtered = next;
    m.filtered_len = len;
    if (m.filtered_len > @as(usize, 0)) {
        if (m.selected >= m.filtered_len) {
            m.selected = m.filtered_len -% @as(usize, 1);
        }
    } else {
        m.selected = 0;
    }
}

pub fn acwm_launch_sort_entries() callconv(.c) void {
    qsort(@ptrCast(@alignCast(m.entries)), m.entries_len, @sizeOf(@TypeOf(m.entries.*)), acwm_launch_entry_cmp);
}

pub fn acwm_launch_toplevels_apply() callconv(.c) void {
    {
        var i: usize = 0;
        _ = &i;
        while (i < m.entries_len) : (i +%= 1) {
            m.entries[i].*.running = false;
        }
    }
    {
        var i: usize = 0;
        _ = &i;
        while (i < m.entries_len) : (i +%= 1) {
            var e: [*c]struct_acwm_launch_entry = m.entries[i];
            _ = &e;
            {
                var j: usize = 0;
                _ = &j;
                while (j < m.toplevels_len) : (j +%= 1) {
                    var t: [*c]struct_acwm_launch_toplevel = m.toplevels[j];
                    _ = &t;
                    if ((t.*.closed or !(t.*.app_id != null)) or (@as(c_int, t.*.app_id[@as(c_int, 0)]) == @as(c_int, '\x00'))) continue;
                    if (acwm_launch_has_id(e, t.*.app_id)) {
                        e.*.running = true;
                    }
                }
            }
        }
    }
    {
        var j: usize = 0;
        _ = &j;
        while (j < m.toplevels_len) : (j +%= 1) {
            var t: [*c]struct_acwm_launch_toplevel = m.toplevels[j];
            _ = &t;
            if (t.*.closed or !(t.*.app_id != null)) continue;
            var matched: bool = false;
            _ = &matched;
            {
                var i: usize = 0;
                _ = &i;
                while (i < m.entries_len) : (i +%= 1) {
                    if (acwm_launch_has_id(m.entries[i], t.*.app_id)) {
                        matched = true;
                        break;
                    }
                }
            }
            if (matched) continue;
            var e: [*c]struct_acwm_launch_entry = acwm_launch_entry_new();
            _ = &e;
            if (!(e != null)) continue;
            e.*.is_window = true;
            e.*.name = strdup(if ((t.*.title != null) and (@as(c_int, t.*.title[@as(c_int, 0)]) != 0)) t.*.title else if (t.*.app_id[@as(c_int, 0)] != 0) t.*.app_id else @constCast("window"));
            e.*.desc = strdup("running window");
            e.*.toplevel = t.*.handle;
            e.*.running = true;
            acwm_launch_add_id(e, t.*.app_id);
        }
    }
}

pub fn acwm_launch_toplevel_handle_title(arg_data: ?*anyopaque, arg_handle: ?*struct_zwlr_foreign_toplevel_handle_v1, arg_title: [*c]const u8) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var handle = arg_handle;
    _ = &handle;
    var title = arg_title;
    _ = &title;
    var t: [*c]struct_acwm_launch_toplevel = @ptrCast(@alignCast(data));
    _ = &t;
    _ = &handle;
    free(@ptrCast(@alignCast(t.*.title)));
    t.*.title = strdup(if (title != null) title else @as([*c]const u8, @ptrCast(@alignCast(@as([*c]const u8, "")))));
}

pub fn acwm_launch_toplevel_handle_app_id(arg_data: ?*anyopaque, arg_handle: ?*struct_zwlr_foreign_toplevel_handle_v1, arg_app_id: [*c]const u8) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var handle = arg_handle;
    _ = &handle;
    var app_id = arg_app_id;
    _ = &app_id;
    var t: [*c]struct_acwm_launch_toplevel = @ptrCast(@alignCast(data));
    _ = &t;
    _ = &handle;
    free(@ptrCast(@alignCast(t.*.app_id)));
    t.*.app_id = strdup(if (app_id != null) app_id else @as([*c]const u8, @ptrCast(@alignCast(@as([*c]const u8, "")))));
}

pub fn acwm_launch_toplevel_handle_state(arg_data: ?*anyopaque, arg_handle: ?*struct_zwlr_foreign_toplevel_handle_v1, arg_state: [*c]struct_wl_array) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var handle = arg_handle;
    _ = &handle;
    var state = arg_state;
    _ = &state;
    _ = &data;
    _ = &handle;
    _ = &state;
}

pub fn acwm_launch_toplevel_handle_done(arg_data: ?*anyopaque, arg_handle: ?*struct_zwlr_foreign_toplevel_handle_v1) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var handle = arg_handle;
    _ = &handle;
    _ = &data;
    _ = &handle;
}

pub fn acwm_launch_toplevel_handle_closed(arg_data: ?*anyopaque, arg_handle: ?*struct_zwlr_foreign_toplevel_handle_v1) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var handle = arg_handle;
    _ = &handle;
    var t: [*c]struct_acwm_launch_toplevel = @ptrCast(@alignCast(data));
    _ = &t;
    _ = &handle;
    t.*.closed = true;
}

pub fn acwm_launch_toplevel_handle_output_enter(arg_data: ?*anyopaque, arg_handle: ?*struct_zwlr_foreign_toplevel_handle_v1, arg_output: ?*struct_wl_output) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var handle = arg_handle;
    _ = &handle;
    var output = arg_output;
    _ = &output;
    _ = &data;
    _ = &handle;
    _ = &output;
}

pub fn acwm_launch_toplevel_handle_output_leave(arg_data: ?*anyopaque, arg_handle: ?*struct_zwlr_foreign_toplevel_handle_v1, arg_output: ?*struct_wl_output) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var handle = arg_handle;
    _ = &handle;
    var output = arg_output;
    _ = &output;
    _ = &data;
    _ = &handle;
    _ = &output;
}

pub fn acwm_launch_toplevel_handle_parent(arg_data: ?*anyopaque, arg_handle: ?*struct_zwlr_foreign_toplevel_handle_v1, arg_parent: ?*struct_zwlr_foreign_toplevel_handle_v1) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var handle = arg_handle;
    _ = &handle;
    var parent = arg_parent;
    _ = &parent;
    _ = &data;
    _ = &handle;
    _ = &parent;
}

pub fn acwm_launch_manager_toplevel(arg_data: ?*anyopaque, arg_manager: ?*struct_zwlr_foreign_toplevel_manager_v1, arg_toplevel: ?*struct_zwlr_foreign_toplevel_handle_v1) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var manager = arg_manager;
    _ = &manager;
    var toplevel = arg_toplevel;
    _ = &toplevel;
    _ = &data;
    _ = &manager;
    var t: [*c]struct_acwm_launch_toplevel = undefined;
    t = @ptrCast(@alignCast(calloc(1, @sizeOf(@TypeOf(t.*)))));
    _ = &t;
    if (!(t != null)) {
        zwlr_foreign_toplevel_handle_v1_destroy(toplevel);
        return;
    }
    t.*.handle = toplevel;
    var next: [*c][*c]struct_acwm_launch_toplevel = @ptrCast(@alignCast(realloc(@ptrCast(@alignCast(m.toplevels)), (m.toplevels_len +% @as(usize, 1)) *% @sizeOf(@TypeOf(m.toplevels.*)))));
    _ = &next;
    if (!(next != null)) {
        free(@ptrCast(@alignCast(t)));
        zwlr_foreign_toplevel_handle_v1_destroy(toplevel);
        return;
    }
    m.toplevels = next;
    m.toplevels[
        blk: {
            const ref = &m.toplevels_len;
            const tmp = ref.*;
            ref.* +%= 1;
            break :blk tmp;
        }
    ] = t;
    _ = zwlr_foreign_toplevel_handle_v1_add_listener(toplevel, &toplevel_listener, @ptrCast(@alignCast(t)));
}

pub fn acwm_launch_manager_finished(arg_data: ?*anyopaque, arg_manager: ?*struct_zwlr_foreign_toplevel_manager_v1) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var manager = arg_manager;
    _ = &manager;
    _ = &data;
    _ = &manager;
    m.foreign_manager = null;
}

pub fn acwm_launch_free_argv(arg_argv: [*c][*c]u8) callconv(.c) void {
    var argv = arg_argv;
    _ = &argv;
    if (!(argv != null)) return;
    {
        var i: usize = 0;
        _ = &i;
        while (argv[i] != null) : (i +%= 1) {
            free(@ptrCast(@alignCast(argv[i])));
        }
    }
    free(@ptrCast(@alignCast(argv)));
}

pub fn acwm_launch_exec_image(arg_path: [*c]const u8) callconv(.c) void {
    var path = arg_path;
    _ = &path;
    // Field-by-field init named glibc's x86_64 padding (__pad0). aarch64's
    // struct stat does not have that field. Zero the whole value instead.
    var st: struct_stat = std.mem.zeroes(struct_stat);
    _ = &st;
    if ((@as(__mode_t, @bitCast(@as(c_int, @intFromBool(stat(path, &st) == @as(c_int, 0))))) != 0) and ((st.st_mode & @as(__mode_t, __S_IEXEC)) != 0)) {
        _ = execl(path, path, @as([*c]u8, null));
    }
    _ = execlp("appimage-run", "appimage-run", path, @as([*c]u8, null));
    _ = execl(path, path, @as([*c]u8, null));
    _exit(127);
}

pub fn acwm_launch_exec_terminal(arg_argv: [*c][*c]u8, arg_desktop_path: [*c]const u8) callconv(.c) void {
    var argv = arg_argv;
    _ = &argv;
    var desktop_path = arg_desktop_path;
    _ = &desktop_path;
    _ = &desktop_path;
    var term_env: [*c]const u8 = getenv("TERMINAL");
    _ = &term_env;
    var candidates: [7][*c]const u8 = [7][*c]const u8{
        @ptrCast(@alignCast(if (term_env != null) @as(?*const anyopaque, @ptrCast(@alignCast(term_env))) else @as(?*const anyopaque, @ptrCast(@alignCast(@as(?*anyopaque, null)))))),
        "foot",
        "alacritty",
        "kitty",
        "wezterm",
        "st",
        "xterm",
    };
    _ = &candidates;
    {
        var i: usize = 0;
        _ = &i;
        while (i < (@sizeOf(@TypeOf(candidates)) / @sizeOf(@TypeOf(candidates[@as(c_int, 0)])))) : (i +%= 1) {
            var term: [*c]const u8 = candidates[i];
            _ = &term;
            if (!(term != null) or !(@as(c_int, term[@as(c_int, 0)]) != 0)) continue;
            var argc: usize = 0;
            _ = &argc;
            while (argv[argc] != null) {
                argc +%= 1;
            }
            var args: [*c][*c]u8 = undefined;
            args = @ptrCast(@alignCast(malloc((argc +% @as(usize, 3)) *% @sizeOf(@TypeOf(args.*)))));
            _ = &args;
            if (!(args != null)) continue;
            args[@as(c_int, 0)] = strdup(term);
            args[@as(c_int, 1)] = strdup("-e");
            {
                var k: usize = 0;
                _ = &k;
                while (k < argc) : (k +%= 1) {
                    args[@as(usize, 2) +% k] = strdup(argv[k]);
                    if (!(args[@as(usize, 2) +% k] != null)) {
                        args[@as(usize, 2) +% k] = null;
                        break;
                    }
                }
            }
            args[argc +% @as(usize, 2)] = null;
            _ = execvp(term, args);
            // execvp only returns on failure; the child continues to the
            // next candidate, so the argv we built (plus its strdups)
            // would otherwise leak per candidate.
            acwm_launch_free_argv(args);
        }
    }
    _ = execvp(argv[@as(c_int, 0)], argv);
    _exit(127);
}

pub fn acwm_launch_entry_spawn(arg_e: [*c]struct_acwm_launch_entry) callconv(.c) void {
    var e = arg_e;
    _ = &e;
    var argv: [*c][*c]u8 = acwm_launch_exec_parse(e.*.exec, e.*.name, e.*.exec_path);
    _ = &argv;
    if (!(argv != null)) return;
    var pid: pid_t = fork();
    _ = &pid;
    if (pid < @as(c_int, 0)) {
        acwm_launch_free_argv(argv);
        return;
    }
    if (pid == @as(c_int, 0)) {
        var pid2: pid_t = fork();
        _ = &pid2;
        if (pid2 < @as(c_int, 0)) {
            _exit(EXIT_FAILURE);
        }
        if (pid2 == @as(c_int, 0)) {
            _ = setsid();
            if (e.*.is_appimage) {
                acwm_launch_exec_image(argv[@as(c_int, 0)]);
            } else if (e.*.terminal) {
                acwm_launch_exec_terminal(argv, e.*.exec_path);
            } else {
                _ = execvp(argv[@as(c_int, 0)], argv);
            }
            _exit(127);
        }
        _exit(EXIT_SUCCESS);
    }
    var status: c_int = undefined;
    _ = &status;
    _ = waitpid(pid, &status, 0);
    acwm_launch_free_argv(argv);
}

pub fn acwm_launch_launch(arg_e: [*c]struct_acwm_launch_entry) callconv(.c) void {
    var e = arg_e;
    _ = &e;
    if (!(e != null)) return;
    if (e.*.is_window) {
        if ((e.*.toplevel != null) and (m.seat != null)) {
            zwlr_foreign_toplevel_handle_v1_activate(e.*.toplevel, m.seat);
            _ = wl_display_flush(m.display);
        }
        acwm_launch_close();
        return;
    }
    acwm_launch_entry_spawn(e);
    acwm_launch_close();
}

pub fn handle_buffer_release(arg_data: ?*anyopaque, arg_wl_buffer_1: ?*struct_wl_buffer) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var wl_buffer_1 = arg_wl_buffer_1;
    _ = &wl_buffer_1;
    var buffer: [*c]struct_acwm_launch_buffer = @ptrCast(@alignCast(data));
    _ = &buffer;
    wl_buffer_destroy(buffer.*.wl_buffer);
    _ = munmap(buffer.*.data, buffer.*.size);
    free(@ptrCast(@alignCast(buffer)));
}

pub fn acwm_launch_buffer_create(arg_width: c_int, arg_height: c_int) callconv(.c) [*c]struct_acwm_launch_buffer {
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    var stride: c_int = width * @as(c_int, 4);
    _ = &stride;
    var size: c_int = stride * height;
    _ = &size;
    var fd: c_int = memfd_create("acwm-launch", MFD_CLOEXEC);
    _ = &fd;
    if (fd < @as(c_int, 0)) return null;
    if (ftruncate(fd, size) < @as(c_int, 0)) {
        _ = close(fd);
        return null;
    }
    var data: ?*anyopaque = mmap(null, @bitCast(@as(c_long, size)), PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
    _ = &data;
    if (data == @as(?*anyopaque, @ptrFromInt(std.math.maxInt(usize)))) {
        _ = close(fd);
        return null;
    }
    var pool: ?*struct_wl_shm_pool = wl_shm_create_pool(m.shm, fd, size);
    _ = &pool;
    var wl_buffer_1: ?*struct_wl_buffer = wl_shm_pool_create_buffer(pool, 0, width, height, stride, WL_SHM_FORMAT_ARGB8888);
    _ = &wl_buffer_1;
    wl_shm_pool_destroy(pool);
    _ = close(fd);
    if (!(wl_buffer_1 != null)) {
        _ = munmap(data, @bitCast(@as(c_long, size)));
        return null;
    }
    var buffer: [*c]struct_acwm_launch_buffer = undefined;
    buffer = @ptrCast(@alignCast(calloc(1, @sizeOf(@TypeOf(buffer.*)))));
    _ = &buffer;
    if (!(buffer != null)) {
        wl_buffer_destroy(wl_buffer_1);
        _ = munmap(data, @bitCast(@as(c_long, size)));
        return null;
    }
    buffer.*.wl_buffer = wl_buffer_1;
    buffer.*.data = data;
    buffer.*.size = @bitCast(@as(c_long, size));
    buffer.*.width = width;
    buffer.*.height = height;
    buffer.*.release.release = handle_buffer_release;
    _ = wl_buffer_add_listener(wl_buffer_1, &buffer.*.release, @ptrCast(@alignCast(buffer)));
    return buffer;
}

pub fn acwm_launch_layout(arg_cr: ?*cairo_t, arg_text: [*c]const u8, arg_font_desc: [*c]const u8) callconv(.c) ?*PangoLayout {
    var cr = arg_cr;
    _ = &cr;
    var text = arg_text;
    _ = &text;
    var font_desc = arg_font_desc;
    _ = &font_desc;
    var layout: ?*PangoLayout = pango_cairo_create_layout(cr);
    _ = &layout;
    var desc: ?*PangoFontDescription = pango_font_description_from_string(font_desc);
    _ = &desc;
    pango_layout_set_font_description(layout, desc);
    pango_font_description_free(desc);
    pango_layout_set_text(layout, if (text != null) text else @as([*c]const u8, @ptrCast(@alignCast(@as([*c]const u8, "")))), -@as(c_int, 1));
    pango_layout_set_single_paragraph_mode(layout, @intFromBool(true));
    return layout;
}

pub fn acwm_launch_layout_ellipsized(arg_cr: ?*cairo_t, arg_text: [*c]const u8, arg_font_desc: [*c]const u8, arg_avail: c_int) callconv(.c) ?*PangoLayout {
    var cr = arg_cr;
    _ = &cr;
    var text = arg_text;
    _ = &text;
    var font_desc = arg_font_desc;
    _ = &font_desc;
    var avail = arg_avail;
    _ = &avail;
    var layout: ?*PangoLayout = acwm_launch_layout(cr, text, font_desc);
    _ = &layout;
    pango_layout_set_ellipsize(layout, PANGO_ELLIPSIZE_END);
    pango_layout_set_width(layout, if (avail > @as(c_int, 0)) avail * PANGO_SCALE else -@as(c_int, 1));
    return layout;
}

pub fn acwm_launch_rows_visible() callconv(.c) usize {
    var rows: usize = if (m.filtered_len > @as(usize, 0)) m.filtered_len else @as(usize, 1);
    _ = &rows;
    if (rows > @as(usize, @bitCast(@as(c_long, m.max_rows)))) {
        rows = @bitCast(@as(c_long, m.max_rows));
    }
    return rows;
}

pub fn acwm_launch_target_height() callconv(.c) u32 {
    return @bitCast(@as(c_int, (((ACWM_LAUNCH_PAD + ACWM_LAUNCH_INPUT_H) + @as(c_int, 2)) + @as(c_int, @bitCast(@as(c_uint, @truncate(acwm_launch_rows_visible() *% @as(usize, ACWM_LAUNCH_ROW_H)))))) + ACWM_LAUNCH_PAD));
}

pub fn acwm_launch_draw_generic_icon(arg_cr: ?*cairo_t, arg_x: f64, arg_y: f64, arg_name: [*c]const u8, arg_selected: bool) callconv(.c) void {
    var cr = arg_cr;
    _ = &cr;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    var name = arg_name;
    _ = &name;
    var selected = arg_selected;
    _ = &selected;
    var r: f64 = undefined;
    _ = &r;
    var g: f64 = undefined;
    _ = &g;
    var b: f64 = undefined;
    _ = &b;
    var a: f64 = undefined;
    _ = &a;
    _ = &selected;
    cairo_set_operator(cr, CAIRO_OPERATOR_OVER);
    rgba_to_cairo(acwm_launch_icon_box, &r, &g, &b, &a);
    cairo_set_source_rgba(cr, r, g, b, a);
    cairo_rectangle(cr, x, y, @floatFromInt(ACWM_LAUNCH_ICON), @floatFromInt(ACWM_LAUNCH_ICON));
    cairo_fill(cr);
    if ((name != null) and (@as(c_int, name[@as(c_int, 0)]) != 0)) {
        var bytes: usize = 1;
        _ = &bytes;
        var lead: u8 = name[@as(c_int, 0)];
        _ = &lead;
        if ((@as(c_int, lead) & @as(c_int, 224)) == @as(c_int, 192)) {
            bytes = 2;
        } else if ((@as(c_int, lead) & @as(c_int, 240)) == @as(c_int, 224)) {
            bytes = 3;
        } else if ((@as(c_int, lead) & @as(c_int, 248)) == @as(c_int, 240)) {
            bytes = 4;
        }
        var letter: [5]u8 = [1]u8{
            0,
        } ++ @as([4]u8, @splat(0));
        _ = &letter;
        {
            var i: usize = 0;
            _ = &i;
            while ((i < bytes) and (@as(c_int, name[i]) != 0)) : (i +%= 1) {
                letter[i] = name[i];
            }
        }
        var layout: ?*PangoLayout = acwm_launch_layout(cr, @ptrCast(@alignCast(&letter)), m.font);
        _ = &layout;
        var w: c_int = 0;
        _ = &w;
        var h: c_int = 0;
        _ = &h;
        pango_layout_get_pixel_size(layout, &w, &h);
        rgba_to_cairo(acwm_launch_dim, &r, &g, &b, &a);
        cairo_set_source_rgba(cr, r, g, b, a);
        cairo_move_to(cr, x + (@as(f64, @floatFromInt(ACWM_LAUNCH_ICON - w)) / @as(f64, 2.0)), y + (@as(f64, @floatFromInt(ACWM_LAUNCH_ICON - h)) / @as(f64, 2.0)));
        pango_cairo_show_layout(cr, layout);
        g_object_unref(@ptrCast(@alignCast(layout)));
    }
}

pub fn acwm_launch_render() callconv(.c) void {
    if (((!(m.surface != null) or !m.configured) or (m.width == @as(u32, 0))) or (m.height == @as(u32, 0))) return;
    var scale: c_int = if (m.scale > @as(c_int, 0)) m.scale else @as(c_int, 1);
    _ = &scale;
    var buffer: [*c]struct_acwm_launch_buffer = acwm_launch_buffer_create(@bitCast(@as(c_uint, @truncate(m.width *% @as(u32, @bitCast(@as(c_int, scale)))))), @bitCast(@as(c_uint, @truncate(m.height *% @as(u32, @bitCast(@as(c_int, scale)))))));
    _ = &buffer;
    if (!(buffer != null)) return;
    var surface: ?*cairo_surface_t = cairo_image_surface_create_for_data(@ptrCast(@alignCast(buffer.*.data)), CAIRO_FORMAT_ARGB32, @bitCast(@as(c_uint, @truncate(m.width *% @as(u32, @bitCast(@as(c_int, scale)))))), @bitCast(@as(c_uint, @truncate(m.height *% @as(u32, @bitCast(@as(c_int, scale)))))), @bitCast(@as(c_uint, @truncate((m.width *% @as(u32, @bitCast(@as(c_int, scale)))) *% @as(u32, 4)))));
    _ = &surface;
    var cr: ?*cairo_t = cairo_create(surface);
    _ = &cr;
    cairo_scale(cr, @floatFromInt(scale), @floatFromInt(scale));
    cairo_set_antialias(cr, CAIRO_ANTIALIAS_BEST);
    var r: f64 = undefined;
    _ = &r;
    var g: f64 = undefined;
    _ = &g;
    var b: f64 = undefined;
    _ = &b;
    var a: f64 = undefined;
    _ = &a;
    cairo_set_operator(cr, CAIRO_OPERATOR_SOURCE);
    rgba_to_cairo(acwm_launch_bg, &r, &g, &b, &a);
    cairo_set_source_rgba(cr, r, g, b, a);
    cairo_paint(cr);
    cairo_set_operator(cr, CAIRO_OPERATOR_OVER);
    rgba_to_cairo(acwm_launch_accent, &r, &g, &b, &a);
    cairo_set_source_rgba(cr, r, g, b, a);
    {
        var marker: ?*PangoLayout = acwm_launch_layout(cr, "❯", m.font);
        _ = &marker;
        var mw: c_int = 0;
        _ = &mw;
        var mh: c_int = 0;
        _ = &mh;
        pango_layout_get_pixel_size(marker, &mw, &mh);
        cairo_move_to(cr, @floatFromInt(ACWM_LAUNCH_PAD), @as(f64, @floatFromInt(ACWM_LAUNCH_PAD)) + (@as(f64, @floatFromInt(ACWM_LAUNCH_INPUT_H - mh)) / @as(f64, 2.0)));
        pango_cairo_show_layout(cr, marker);
        g_object_unref(@ptrCast(@alignCast(marker)));
    }
    {
        var text: [*c]const u8 = if (m.input_len != 0) @as([*c]u8, @ptrCast(@alignCast(&m.input))) else @constCast("type to search...");
        _ = &text;
        var layout: ?*PangoLayout = acwm_launch_layout(cr, text, m.font);
        _ = &layout;
        var tw: c_int = 0;
        _ = &tw;
        var th: c_int = 0;
        _ = &th;
        pango_layout_get_pixel_size(layout, &tw, &th);
        rgba_to_cairo(if (m.input_len != 0) acwm_launch_text else acwm_launch_dim, &r, &g, &b, &a);
        cairo_set_source_rgba(cr, r, g, b, a);
        cairo_move_to(cr, @floatFromInt(ACWM_LAUNCH_PAD + @as(c_int, 30)), @as(f64, @floatFromInt(ACWM_LAUNCH_PAD)) + (@as(f64, @floatFromInt(ACWM_LAUNCH_INPUT_H - th)) / @as(f64, 2.0)));
        pango_cairo_show_layout(cr, layout);
        g_object_unref(@ptrCast(@alignCast(layout)));
        rgba_to_cairo(acwm_launch_dim, &r, &g, &b, &a);
        cairo_set_source_rgba(cr, r, g, b, a);
        cairo_rectangle(cr, @as(f64, @floatFromInt((ACWM_LAUNCH_PAD + @as(c_int, 30)) + tw)) + @as(f64, 3.0), @as(f64, @floatFromInt(ACWM_LAUNCH_PAD)) + (@as(f64, @floatFromInt(ACWM_LAUNCH_INPUT_H - ACWM_LAUNCH_ICON)) / @as(f64, 2.0)), 2.0, @floatFromInt(ACWM_LAUNCH_ICON));
        cairo_fill(cr);
    }
    rgba_to_cairo(acwm_launch_hairline, &r, &g, &b, &a);
    cairo_set_source_rgba(cr, r, g, b, a);
    var sep_y: f64 = @floatFromInt(ACWM_LAUNCH_PAD + ACWM_LAUNCH_INPUT_H);
    _ = &sep_y;
    cairo_rectangle(cr, @floatFromInt(@as(c_int, 0)), sep_y, @floatFromInt(m.width), 1.0);
    cairo_fill(cr);
    if (m.filtered_len == @as(usize, 0)) {
        cairo_set_operator(cr, CAIRO_OPERATOR_OVER);
        rgba_to_cairo(acwm_launch_dim, &r, &g, &b, &a);
        cairo_set_source_rgba(cr, r, g, b, a);
        var layout: ?*PangoLayout = acwm_launch_layout(cr, "no matching apps", m.font);
        _ = &layout;
        var th: c_int = 0;
        _ = &th;
        pango_layout_get_pixel_size(layout, null, &th);
        cairo_move_to(cr, @floatFromInt((ACWM_LAUNCH_PAD + ACWM_LAUNCH_ICON) + @as(c_int, 20)), (sep_y + (@as(f64, @floatFromInt(ACWM_LAUNCH_ROW_H - th)) / @as(f64, 2.0))) + @as(f64, 2.0));
        pango_cairo_show_layout(cr, layout);
        g_object_unref(@ptrCast(@alignCast(layout)));
    } else {
        var rows: usize = acwm_launch_rows_visible();
        _ = &rows;
        {
            var i: usize = 0;
            _ = &i;
            while (i < rows) : (i +%= 1) {
                var index_1: usize = m.filtered[i];
                _ = &index_1;
                var e: [*c]struct_acwm_launch_entry = m.entries[index_1];
                _ = &e;
                var row_y: f64 = (sep_y + @as(f64, 2.0)) + (@as(f64, @floatFromInt(i)) * @as(f64, @floatFromInt(ACWM_LAUNCH_ROW_H)));
                _ = &row_y;
                var sel: bool = i == m.selected;
                _ = &sel;
                if (sel) {
                    cairo_set_operator(cr, CAIRO_OPERATOR_OVER);
                    rgba_to_cairo(acwm_launch_row_sel, &r, &g, &b, &a);
                    cairo_set_source_rgba(cr, r, g, b, a);
                    cairo_rectangle(cr, 6.0, row_y, @as(f64, @floatFromInt(m.width)) - @as(f64, 12.0), @as(f64, @floatFromInt(ACWM_LAUNCH_ROW_H)) - @as(f64, 2.0));
                    cairo_fill(cr);
                }
                cairo_set_operator(cr, CAIRO_OPERATOR_OVER);
                var icon_x: c_int = ACWM_LAUNCH_PAD + @as(c_int, 6);
                _ = &icon_x;
                var icon_y: f64 = (row_y + (@as(f64, @floatFromInt(ACWM_LAUNCH_ROW_H - ACWM_LAUNCH_ICON)) / @as(f64, 2.0))) + @as(f64, 1.0);
                _ = &icon_y;
                var icon: ?*cairo_surface_t = acwm_launch_icon_surface(e, ACWM_LAUNCH_ICON);
                _ = &icon;
                if (icon != null) {
                    var iw: c_int = cairo_image_surface_get_width(icon);
                    _ = &iw;
                    var ih: c_int = cairo_image_surface_get_height(icon);
                    _ = &ih;
                    cairo_set_source_surface(cr, icon, @as(f64, @floatFromInt(icon_x)) + (@as(f64, @floatFromInt(ACWM_LAUNCH_ICON - iw)) / @as(f64, 2.0)), icon_y + (@as(f64, @floatFromInt(ACWM_LAUNCH_ICON - ih)) / @as(f64, 2.0)));
                    cairo_paint_with_alpha(cr, if (sel) @as(f64, 1.0) else @as(f64, 0.85));
                } else {
                    acwm_launch_draw_generic_icon(cr, @floatFromInt(icon_x), icon_y, e.*.name, sel);
                }
                var text_x: c_int = (icon_x + ACWM_LAUNCH_ICON) + @as(c_int, 12);
                _ = &text_x;
                var text_avail: c_int = (@as(c_int, @bitCast(@as(c_uint, @truncate(m.width)))) - text_x) - @as(c_int, 30);
                _ = &text_avail;
                var name_l: ?*PangoLayout = acwm_launch_layout_ellipsized(cr, e.*.name, m.font, text_avail);
                _ = &name_l;
                rgba_to_cairo(acwm_launch_text, &r, &g, &b, &a);
                cairo_set_source_rgba(cr, r, g, b, a);
                cairo_move_to(cr, @floatFromInt(text_x), row_y + @as(f64, 6.0));
                pango_cairo_show_layout(cr, name_l);
                g_object_unref(@ptrCast(@alignCast(name_l)));
                if ((e.*.desc != null) and (@as(c_int, e.*.desc[@as(c_int, 0)]) != 0)) {
                    var desc_l: ?*PangoLayout = acwm_launch_layout_ellipsized(cr, e.*.desc, m.desc_font, text_avail);
                    _ = &desc_l;
                    rgba_to_cairo(acwm_launch_dim, &r, &g, &b, &a);
                    cairo_set_source_rgba(cr, r, g, b, a);
                    cairo_move_to(cr, @floatFromInt(text_x), row_y + @as(f64, 23.0));
                    pango_cairo_show_layout(cr, desc_l);
                    g_object_unref(@ptrCast(@alignCast(desc_l)));
                }
                if (e.*.running) {
                    rgba_to_cairo(acwm_launch_accent, &r, &g, &b, &a);
                    cairo_set_source_rgba(cr, r, g, b, a);
                    cairo_arc(cr, @as(f64, @floatFromInt(m.width)) - @as(f64, 20.0), row_y + (@as(f64, @floatFromInt(ACWM_LAUNCH_ROW_H)) / @as(f64, 2.0)), 4.0, @floatFromInt(@as(c_int, 0)), @as(f64, @floatFromInt(@as(c_int, 2))) * M_PI);
                    cairo_fill(cr);
                }
            }
        }
    }
    cairo_destroy(cr);
    cairo_surface_flush(surface);
    wl_surface_set_buffer_scale(m.surface, scale);
    wl_surface_attach(m.surface, buffer.*.wl_buffer, 0, 0);
    wl_surface_damage_buffer(m.surface, 0, 0, @bitCast(@as(c_uint, @truncate(m.width *% @as(u32, @bitCast(@as(c_int, scale)))))), @bitCast(@as(c_uint, @truncate(m.height *% @as(u32, @bitCast(@as(c_int, scale)))))));
    wl_surface_commit(m.surface);
    cairo_surface_destroy(surface);
}

pub fn acwm_launch_refresh() callconv(.c) void {
    var height: u32 = acwm_launch_target_height();
    _ = &height;
    var width: u32 = m.target_width;
    _ = &width;
    if (!m.configured) return;
    if ((height != m.height) or (width != m.width)) {
        zwlr_layer_surface_v1_set_size(m.layer_surface, width, height);
        wl_surface_commit(m.surface);
        m.width = width;
        m.height = height;
    } else {
        acwm_launch_render();
    }
}

pub fn acwm_launch_layer_configure(arg_data: ?*anyopaque, arg_layer_surface: ?*struct_zwlr_layer_surface_v1, arg_serial: u32, arg_width: u32, arg_height: u32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var layer_surface = arg_layer_surface;
    _ = &layer_surface;
    var serial = arg_serial;
    _ = &serial;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = &data;
    zwlr_layer_surface_v1_ack_configure(layer_surface, serial);
    if (width > @as(u32, 0)) {
        m.width = width;
    }
    if (height > @as(u32, 0)) {
        m.height = height;
    }
    if (!m.configured or (width != m.target_width)) {
        zwlr_layer_surface_v1_set_size(layer_surface, m.target_width, acwm_launch_target_height());
        wl_surface_commit(m.surface);
    }
    m.configured = true;
    acwm_launch_render();
}

pub fn acwm_launch_layer_closed(arg_data: ?*anyopaque, arg_layer_surface: ?*struct_zwlr_layer_surface_v1) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var layer_surface = arg_layer_surface;
    _ = &layer_surface;
    _ = &data;
    _ = &layer_surface;
    acwm_launch_close();
}

pub fn acwm_launch_hover_at(arg_sx: f64, arg_sy: f64) callconv(.c) void {
    var sx = arg_sx;
    _ = &sx;
    var sy = arg_sy;
    _ = &sy;
    var rows_start: f64 = @floatFromInt((ACWM_LAUNCH_PAD + ACWM_LAUNCH_INPUT_H) + @as(c_int, 2));
    _ = &rows_start;
    if (m.filtered_len == @as(usize, 0)) return;
    if ((sx < @as(f64, @floatFromInt(@as(c_int, 0)))) or (sy < rows_start)) return;
    var row: usize = @intFromFloat((sy - rows_start) / @as(f64, @floatFromInt(ACWM_LAUNCH_ROW_H)));
    _ = &row;
    if (row >= acwm_launch_rows_visible()) return;
    if (m.selected != row) {
        m.selected = row;
        acwm_launch_render();
    }
}

pub fn acwm_launch_pointer_enter(arg_data: ?*anyopaque, arg_pointer: ?*struct_wl_pointer, arg_serial: u32, arg_surface: ?*struct_wl_surface, arg_sx: wl_fixed_t, arg_sy: wl_fixed_t) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var pointer = arg_pointer;
    _ = &pointer;
    var serial = arg_serial;
    _ = &serial;
    var surface = arg_surface;
    _ = &surface;
    var sx = arg_sx;
    _ = &sx;
    var sy = arg_sy;
    _ = &sy;
    _ = &data;
    _ = &pointer;
    _ = &serial;
    _ = &surface;
    m.pointer_x = wl_fixed_to_double(sx);
    m.pointer_y = wl_fixed_to_double(sy);
    acwm_launch_hover_at(m.pointer_x, m.pointer_y);
}

pub fn acwm_launch_pointer_leave(arg_data: ?*anyopaque, arg_pointer: ?*struct_wl_pointer, arg_serial: u32, arg_surface: ?*struct_wl_surface) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var pointer = arg_pointer;
    _ = &pointer;
    var serial = arg_serial;
    _ = &serial;
    var surface = arg_surface;
    _ = &surface;
    _ = &data;
    _ = &pointer;
    _ = &serial;
    _ = &surface;
}

pub fn acwm_launch_pointer_motion(arg_data: ?*anyopaque, arg_pointer: ?*struct_wl_pointer, arg_time_1: u32, arg_sx: wl_fixed_t, arg_sy: wl_fixed_t) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var pointer = arg_pointer;
    _ = &pointer;
    var time_1 = arg_time_1;
    _ = &time_1;
    var sx = arg_sx;
    _ = &sx;
    var sy = arg_sy;
    _ = &sy;
    _ = &data;
    _ = &pointer;
    _ = &time_1;
    m.pointer_x = wl_fixed_to_double(sx);
    m.pointer_y = wl_fixed_to_double(sy);
    acwm_launch_hover_at(m.pointer_x, m.pointer_y);
}

pub fn acwm_launch_pointer_button(arg_data: ?*anyopaque, arg_pointer: ?*struct_wl_pointer, arg_serial: u32, arg_time_1: u32, arg_button: u32, arg_state: u32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var pointer = arg_pointer;
    _ = &pointer;
    var serial = arg_serial;
    _ = &serial;
    var time_1 = arg_time_1;
    _ = &time_1;
    var button = arg_button;
    _ = &button;
    var state = arg_state;
    _ = &state;
    _ = &data;
    _ = &pointer;
    _ = &serial;
    _ = &time_1;
    if (button != @as(u32, BTN_LEFT)) return;
    if (state == @as(u32, WL_POINTER_BUTTON_STATE_RELEASED)) return;
    var rows_start: f64 = @floatFromInt((ACWM_LAUNCH_PAD + ACWM_LAUNCH_INPUT_H) + @as(c_int, 2));
    _ = &rows_start;
    if (m.filtered_len == @as(usize, 0)) return;
    if (m.pointer_y < rows_start) return;
    var row: usize = @intFromFloat((m.pointer_y - rows_start) / @as(f64, @floatFromInt(ACWM_LAUNCH_ROW_H)));
    _ = &row;
    if (row >= acwm_launch_rows_visible()) return;
    if (row < m.filtered_len) {
        acwm_launch_launch(m.entries[m.filtered[row]]);
    }
}

pub fn acwm_launch_pointer_axis(arg_data: ?*anyopaque, arg_pointer: ?*struct_wl_pointer, arg_time_1: u32, arg_axis: u32, arg_value: wl_fixed_t) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var pointer = arg_pointer;
    _ = &pointer;
    var time_1 = arg_time_1;
    _ = &time_1;
    var axis = arg_axis;
    _ = &axis;
    var value = arg_value;
    _ = &value;
    _ = &data;
    _ = &pointer;
    _ = &time_1;
    if (axis != @as(u32, WL_POINTER_AXIS_VERTICAL_SCROLL)) return;
    var v: f64 = wl_fixed_to_double(value);
    _ = &v;
    if (fabs(v) < @as(f64, 5.0)) return;
    if (m.filtered_len == @as(usize, 0)) return;
    var new_sel: usize = m.selected;
    _ = &new_sel;
    if (v > @as(f64, @floatFromInt(@as(c_int, 0)))) {
        if ((new_sel +% @as(usize, 1)) < m.filtered_len) {
            new_sel +%= 1;
        }
    } else {
        if (new_sel > @as(usize, 0)) {
            new_sel -%= 1;
        }
    }
    if (new_sel != m.selected) {
        m.selected = new_sel;
        acwm_launch_render();
    }
}

pub fn acwm_launch_pointer_frame(arg_data: ?*anyopaque, arg_pointer: ?*struct_wl_pointer) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var pointer = arg_pointer;
    _ = &pointer;
    _ = &data;
    _ = &pointer;
}

pub fn acwm_launch_pointer_axis_source(arg_data: ?*anyopaque, arg_pointer: ?*struct_wl_pointer, arg_source: u32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var pointer = arg_pointer;
    _ = &pointer;
    var source = arg_source;
    _ = &source;
    _ = &data;
    _ = &pointer;
    _ = &source;
}

pub fn acwm_launch_pointer_axis_stop(arg_data: ?*anyopaque, arg_pointer: ?*struct_wl_pointer, arg_time_1: u32, arg_axis: u32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var pointer = arg_pointer;
    _ = &pointer;
    var time_1 = arg_time_1;
    _ = &time_1;
    var axis = arg_axis;
    _ = &axis;
    _ = &data;
    _ = &pointer;
    _ = &time_1;
    _ = &axis;
}

pub fn acwm_launch_pointer_axis_discrete(arg_data: ?*anyopaque, arg_pointer: ?*struct_wl_pointer, arg_axis: u32, arg_discrete: i32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var pointer = arg_pointer;
    _ = &pointer;
    var axis = arg_axis;
    _ = &axis;
    var discrete = arg_discrete;
    _ = &discrete;
    _ = &data;
    _ = &pointer;
    _ = &axis;
    _ = &discrete;
}

pub fn acwm_launch_edit_backspace() callconv(.c) void {
    if (m.input_len == @as(usize, 0)) return;
    var n: usize = m.input_len;
    _ = &n;
    while ((n > @as(usize, 0)) and ((@as(c_int, @as(u8, m.input[n -% @as(usize, 1)])) & @as(c_int, 192)) == @as(c_int, 128))) {
        n -%= 1;
    }
    if (n > @as(usize, 0)) {
        n -%= 1;
    }
    m.input_len = n;
    m.input[n] = '\x00';
}

pub fn acwm_launch_edit_kill_word() callconv(.c) void {
    var n: usize = m.input_len;
    _ = &n;
    while ((n > @as(usize, 0)) and ((@as(c_int, m.input[n -% @as(usize, 1)]) == @as(c_int, ' ')) or (@as(c_int, m.input[n -% @as(usize, 1)]) == @as(c_int, '\t')))) {
        n -%= 1;
    }
    while (((n > @as(usize, 0)) and (@as(c_int, m.input[n -% @as(usize, 1)]) != @as(c_int, ' '))) and (@as(c_int, m.input[n -% @as(usize, 1)]) != @as(c_int, '\t'))) {
        n -%= 1;
    }
    m.input_len = n;
    m.input[n] = '\x00';
}

pub fn acwm_launch_input_append(arg_text: [*c]const u8, arg_len: usize) callconv(.c) void {
    var text = arg_text;
    _ = &text;
    var len = arg_len;
    _ = &len;
    if ((m.input_len +% len) >= @as(usize, ACWM_LAUNCH_MAX_INPUT)) return;
    _ = memcpy(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&m.input))) + m.input_len)), @ptrCast(@alignCast(text)), len);
    m.input_len +%= len;
    m.input[m.input_len] = '\x00';
}

pub fn acwm_launch_mod_active(arg_name: [*c]const u8) callconv(.c) bool {
    var name = arg_name;
    _ = &name;
    if (!(m.xkb_state != null)) return false;
    return xkb_state_mod_name_is_active(m.xkb_state, name, XKB_STATE_MODS_EFFECTIVE) > @as(c_int, 0);
}

pub fn acwm_launch_handle_keysym(arg_sym: xkb_keysym_t) callconv(.c) void {
    var sym = arg_sym;
    _ = &sym;
    if (sym == @as(xkb_keysym_t, XKB_KEY_Escape)) {
        acwm_launch_close();
        return;
    }
    if ((sym == @as(xkb_keysym_t, XKB_KEY_Return)) or (sym == @as(xkb_keysym_t, XKB_KEY_KP_Enter))) {
        if (m.filtered_len == @as(usize, 0)) return;
        acwm_launch_launch(m.entries[m.filtered[m.selected % m.filtered_len]]);
        return;
    }
    var move: bool = acwm_launch_mod_active("Shift");
    _ = &move;
    if (((sym == @as(xkb_keysym_t, XKB_KEY_Up)) or (sym == @as(xkb_keysym_t, XKB_KEY_ISO_Left_Tab))) or ((sym == @as(xkb_keysym_t, XKB_KEY_Tab)) and move)) {
        if (m.selected > @as(usize, 0)) {
            m.selected -%= 1;
            acwm_launch_render();
        }
        return;
    }
    if (((sym == @as(xkb_keysym_t, XKB_KEY_Down)) or ((sym == @as(xkb_keysym_t, XKB_KEY_Tab)) and !move)) or (sym == @as(xkb_keysym_t, XKB_KEY_KP_Tab))) {
        if ((m.selected +% @as(usize, 1)) < m.filtered_len) {
            m.selected +%= 1;
            acwm_launch_render();
        }
        return;
    }
    if (sym == @as(xkb_keysym_t, XKB_KEY_BackSpace)) {
        acwm_launch_edit_backspace();
        acwm_launch_refilter();
        acwm_launch_refresh();
        return;
    }
    if (sym == @as(xkb_keysym_t, XKB_KEY_Delete)) {
        acwm_launch_refilter();
        acwm_launch_refresh();
        return;
    }
    if (acwm_launch_mod_active("Control")) {
        if (sym == @as(xkb_keysym_t, XKB_KEY_u)) {
            m.input_len = 0;
            m.input[@as(c_int, 0)] = '\x00';
            acwm_launch_refilter();
            acwm_launch_refresh();
            return;
        }
        if (sym == @as(xkb_keysym_t, XKB_KEY_w)) {
            acwm_launch_edit_kill_word();
            acwm_launch_refilter();
            acwm_launch_refresh();
            return;
        }
        return;
    }
    var buffer: [8]u8 = [1]u8{
        0,
    } ++ @as([7]u8, @splat(0));
    _ = &buffer;
    var n: c_int = xkb_keysym_to_utf8(sym, @ptrCast(@alignCast(&buffer)), @sizeOf(@TypeOf(buffer)));
    _ = &n;
    if (n > @as(c_int, 0)) {
        acwm_launch_input_append(@ptrCast(@alignCast(&buffer)), @as(usize, @bitCast(@as(c_long, n))) -% @as(usize, 1));
        acwm_launch_refilter();
        acwm_launch_refresh();
    }
}

pub fn acwm_launch_keyboard_keymap(arg_data: ?*anyopaque, arg_keyboard: ?*struct_wl_keyboard, arg_format: u32, arg_fd: i32, arg_size: u32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var keyboard = arg_keyboard;
    _ = &keyboard;
    var format = arg_format;
    _ = &format;
    var fd = arg_fd;
    _ = &fd;
    var size = arg_size;
    _ = &size;
    _ = &data;
    _ = &keyboard;
    if (format != @as(u32, WL_KEYBOARD_KEYMAP_FORMAT_XKB_V1)) {
        _ = close(fd);
        return;
    }
    var map: [*c]u8 = @ptrCast(@alignCast(mmap(null, size, PROT_READ, MAP_PRIVATE, fd, 0)));
    _ = &map;
    _ = close(fd);
    if (@as(?*anyopaque, @ptrCast(@alignCast(map))) == @as(?*anyopaque, @ptrFromInt(std.math.maxInt(usize)))) return;
    if (m.xkb_keymap != null) {
        xkb_keymap_unref(m.xkb_keymap);
    }
    m.xkb_keymap = xkb_keymap_new_from_buffer(m.xkb_ctx, map, size, XKB_KEYMAP_FORMAT_TEXT_V1, XKB_KEYMAP_COMPILE_NO_FLAGS);
    _ = munmap(@ptrCast(@alignCast(map)), size);
    if (m.xkb_state != null) {
        xkb_state_unref(m.xkb_state);
    }
    m.xkb_state = @ptrCast(@alignCast(if (m.xkb_keymap != null) @as(?*anyopaque, @ptrCast(@alignCast(xkb_state_new(m.xkb_keymap)))) else @as(?*anyopaque, null)));
}

pub fn acwm_launch_keyboard_enter(arg_data: ?*anyopaque, arg_keyboard: ?*struct_wl_keyboard, arg_serial: u32, arg_surface: ?*struct_wl_surface, arg_keys: [*c]struct_wl_array) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var keyboard = arg_keyboard;
    _ = &keyboard;
    var serial = arg_serial;
    _ = &serial;
    var surface = arg_surface;
    _ = &surface;
    var keys = arg_keys;
    _ = &keys;
    _ = &data;
    _ = &keyboard;
    _ = &serial;
    _ = &surface;
    _ = &keys;
}

pub fn acwm_launch_keyboard_leave(arg_data: ?*anyopaque, arg_keyboard: ?*struct_wl_keyboard, arg_serial: u32, arg_surface: ?*struct_wl_surface) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var keyboard = arg_keyboard;
    _ = &keyboard;
    var serial = arg_serial;
    _ = &serial;
    var surface = arg_surface;
    _ = &surface;
    _ = &data;
    _ = &keyboard;
    _ = &serial;
    _ = &surface;
}

pub fn acwm_launch_keyboard_key(arg_data: ?*anyopaque, arg_keyboard: ?*struct_wl_keyboard, arg_serial: u32, arg_time_1: u32, arg_key: u32, arg_state: u32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var keyboard = arg_keyboard;
    _ = &keyboard;
    var serial = arg_serial;
    _ = &serial;
    var time_1 = arg_time_1;
    _ = &time_1;
    var key = arg_key;
    _ = &key;
    var state = arg_state;
    _ = &state;
    _ = &data;
    _ = &keyboard;
    _ = &serial;
    _ = &time_1;
    if (state != @as(u32, WL_KEYBOARD_KEY_STATE_PRESSED)) return;
    if (!(m.xkb_state != null)) return;
    var syms: [*c]const xkb_keysym_t = undefined;
    _ = &syms;
    var count: c_int = xkb_state_key_get_syms(m.xkb_state, key +% @as(u32, 8), &syms);
    _ = &count;
    {
        var i: c_int = 0;
        _ = &i;
        while (i < count) : (i += 1) {
            acwm_launch_handle_keysym(syms[@bitCast(@as(isize, @intCast(i)))]);
            if (!m.running) break;
        }
    }
}

pub fn acwm_launch_keyboard_modifiers(arg_data: ?*anyopaque, arg_keyboard: ?*struct_wl_keyboard, arg_serial: u32, arg_mods_depressed: u32, arg_mods_latched: u32, arg_mods_locked: u32, arg_group: u32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var keyboard = arg_keyboard;
    _ = &keyboard;
    var serial = arg_serial;
    _ = &serial;
    var mods_depressed = arg_mods_depressed;
    _ = &mods_depressed;
    var mods_latched = arg_mods_latched;
    _ = &mods_latched;
    var mods_locked = arg_mods_locked;
    _ = &mods_locked;
    var group = arg_group;
    _ = &group;
    _ = &data;
    _ = &keyboard;
    _ = &serial;
    if (m.xkb_state != null) {
        _ = xkb_state_update_mask(m.xkb_state, mods_depressed, mods_latched, mods_locked, 0, 0, group);
    }
}

pub fn acwm_launch_keyboard_repeat_info(arg_data: ?*anyopaque, arg_keyboard: ?*struct_wl_keyboard, arg_rate: i32, arg_delay: i32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var keyboard = arg_keyboard;
    _ = &keyboard;
    var rate = arg_rate;
    _ = &rate;
    var delay = arg_delay;
    _ = &delay;
    _ = &data;
    _ = &keyboard;
    _ = &rate;
    _ = &delay;
}

pub fn acwm_launch_seat_capabilities(arg_data: ?*anyopaque, arg_seat: ?*struct_wl_seat, arg_capabilities: u32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var seat = arg_seat;
    _ = &seat;
    var capabilities = arg_capabilities;
    _ = &capabilities;
    _ = &data;
    if (((capabilities & @as(u32, WL_SEAT_CAPABILITY_POINTER)) != 0) and (@as(u32, @bitCast(@as(c_int, @intFromBool(!(m.pointer != null))))) != 0)) {
        m.pointer = wl_seat_get_pointer(seat);
        _ = wl_pointer_add_listener(m.pointer, &pointer_listener, null);
    }
    if (((capabilities & @as(u32, WL_SEAT_CAPABILITY_KEYBOARD)) != 0) and (@as(u32, @bitCast(@as(c_int, @intFromBool(!(m.keyboard != null))))) != 0)) {
        m.keyboard = wl_seat_get_keyboard(seat);
        _ = wl_keyboard_add_listener(m.keyboard, &keyboard_listener, null);
    }
}

pub fn acwm_launch_seat_name(arg_data: ?*anyopaque, arg_seat: ?*struct_wl_seat, arg_name: [*c]const u8) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var seat = arg_seat;
    _ = &seat;
    var name = arg_name;
    _ = &name;
    _ = &data;
    _ = &seat;
    _ = &name;
}

pub fn acwm_launch_output_name(arg_data: ?*anyopaque, arg_wl_output_1: ?*struct_wl_output, arg_name: [*c]const u8) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
    var name = arg_name;
    _ = &name;
    var output: [*c]struct_acwm_launch_output = @ptrCast(@alignCast(data));
    _ = &output;
    _ = &wl_output_1;
    free(@ptrCast(@alignCast(output.*.name)));
    output.*.name = strdup(name);
}

pub fn acwm_launch_output_geometry(arg_data: ?*anyopaque, arg_wl_output_1: ?*struct_wl_output, arg_x: i32, arg_y: i32, arg_physical_width: i32, arg_physical_height: i32, arg_subpixel: i32, arg_make: [*c]const u8, arg_model: [*c]const u8, arg_transform: i32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    var physical_width = arg_physical_width;
    _ = &physical_width;
    var physical_height = arg_physical_height;
    _ = &physical_height;
    var subpixel = arg_subpixel;
    _ = &subpixel;
    var make = arg_make;
    _ = &make;
    var model = arg_model;
    _ = &model;
    var transform = arg_transform;
    _ = &transform;
    _ = &data;
    _ = &wl_output_1;
    _ = &x;
    _ = &y;
    _ = &physical_width;
    _ = &physical_height;
    _ = &subpixel;
    _ = &make;
    _ = &model;
    _ = &transform;
}

pub fn acwm_launch_output_mode(arg_data: ?*anyopaque, arg_wl_output_1: ?*struct_wl_output, arg_flags: u32, arg_width: i32, arg_height: i32, arg_refresh: i32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
    var flags = arg_flags;
    _ = &flags;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    var refresh = arg_refresh;
    _ = &refresh;
    _ = &data;
    _ = &wl_output_1;
    _ = &flags;
    _ = &width;
    _ = &height;
    _ = &refresh;
}

pub fn acwm_launch_output_done(arg_data: ?*anyopaque, arg_wl_output_1: ?*struct_wl_output) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
    _ = &data;
    _ = &wl_output_1;
}

pub fn acwm_launch_output_scale(arg_data: ?*anyopaque, arg_wl_output_1: ?*struct_wl_output, arg_factor: i32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
    var factor = arg_factor;
    _ = &factor;
    var output: [*c]struct_acwm_launch_output = @ptrCast(@alignCast(data));
    _ = &output;
    _ = &wl_output_1;
    output.*.scale = if (factor > @as(c_int, 0)) factor else @as(c_int, 1);
}

pub fn acwm_launch_output_description(arg_data: ?*anyopaque, arg_wl_output_1: ?*struct_wl_output, arg_description: [*c]const u8) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
    var description = arg_description;
    _ = &description;
    _ = &data;
    _ = &wl_output_1;
    _ = &description;
}

pub fn acwm_launch_registry_global(arg_data: ?*anyopaque, arg_registry: ?*struct_wl_registry, arg_name: u32, arg_interface: [*c]const u8, arg_version: u32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var registry = arg_registry;
    _ = &registry;
    var name = arg_name;
    _ = &name;
    var interface = arg_interface;
    _ = &interface;
    var version = arg_version;
    _ = &version;
    _ = &data;
    if (strcmp(interface, wl_compositor_interface.name) == @as(c_int, 0)) {
        m.compositor = @ptrCast(@alignCast(wl_registry_bind(registry, name, &wl_compositor_interface, if (version > @as(u32, 4)) @as(u32, 4) else version)));
    } else if (strcmp(interface, wl_shm_interface.name) == @as(c_int, 0)) {
        m.shm = @ptrCast(@alignCast(wl_registry_bind(registry, name, &wl_shm_interface, 1)));
    } else if (strcmp(interface, wl_seat_interface.name) == @as(c_int, 0)) {
        m.seat = @ptrCast(@alignCast(wl_registry_bind(registry, name, &wl_seat_interface, if (version > @as(u32, 5)) @as(u32, 5) else version)));
        _ = wl_seat_add_listener(m.seat, &seat_listener, null);
    } else if (strcmp(interface, zwlr_layer_shell_v1_interface.name) == @as(c_int, 0)) {
        m.layer_shell = @ptrCast(@alignCast(wl_registry_bind(registry, name, &zwlr_layer_shell_v1_interface, if (version > @as(u32, 4)) @as(u32, 4) else version)));
    } else if (strcmp(interface, zwlr_foreign_toplevel_manager_v1_interface.name) == @as(c_int, 0)) {
        m.foreign_manager = @ptrCast(@alignCast(wl_registry_bind(registry, name, &zwlr_foreign_toplevel_manager_v1_interface, if (version > @as(u32, 3)) @as(u32, 3) else version)));
        if (m.foreign_manager != null)
            _ = zwlr_foreign_toplevel_manager_v1_add_listener(m.foreign_manager, &toplevel_manager_listener, null);
    } else if (strcmp(interface, wl_output_interface.name) == @as(c_int, 0)) {
        var output: [*c]struct_acwm_launch_output = undefined;
        output = @ptrCast(@alignCast(calloc(1, @sizeOf(@TypeOf(output.*)))));
        _ = &output;
        if (!(output != null)) return;
        output.*.global_name = name;
        output.*.wl_output = @ptrCast(@alignCast(wl_registry_bind(registry, name, &wl_output_interface, if (version > @as(u32, 4)) @as(u32, 4) else version)));
        // wl_proxy_add_listener aborts on a null proxy (OOM-only, but the
        // output is still tracked, so keep the entry consistent).
        if (output.*.wl_output != null)
            _ = wl_output_add_listener(output.*.wl_output, &output_listener, @ptrCast(@alignCast(output)));
        wl_list_insert(m.outputs.prev, &output.*.link);
    }
}

pub fn acwm_launch_registry_global_remove(arg_data: ?*anyopaque, arg_registry: ?*struct_wl_registry, arg_name: u32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var registry = arg_registry;
    _ = &registry;
    var name = arg_name;
    _ = &name;
    _ = &data;
    _ = &registry;
    _ = &name;
}

pub fn acwm_launch_setup_surface() callconv(.c) void {
    m.surface = wl_compositor_create_surface(m.compositor);
    m.layer_surface = zwlr_layer_shell_v1_get_layer_surface(m.layer_shell, m.surface, m.output, ZWLR_LAYER_SHELL_V1_LAYER_OVERLAY, "acwm-launch");
    _ = zwlr_layer_surface_v1_add_listener(m.layer_surface, &layer_surface_listener, null);
    zwlr_layer_surface_v1_set_exclusive_zone(m.layer_surface, -@as(c_int, 1));
    zwlr_layer_surface_v1_set_keyboard_interactivity(m.layer_surface, ZWLR_LAYER_SURFACE_V1_KEYBOARD_INTERACTIVITY_EXCLUSIVE);
    m.width = m.target_width;
    m.height = acwm_launch_target_height();
    zwlr_layer_surface_v1_set_size(m.layer_surface, m.width, m.height);
    wl_surface_commit(m.surface);
}

pub fn acwm_launch_small_font(arg_font: [*c]const u8) callconv(.c) [*c]u8 {
    var font = arg_font;
    _ = &font;
    if (!(font != null) or !(@as(c_int, font[@as(c_int, 0)]) != 0)) return strdup("sans 9");
    var copy: [*c]u8 = strdup(font);
    _ = &copy;
    if (!(copy != null)) return null;
    var last_space: [*c]u8 = strrchr(copy, ' ');
    _ = &last_space;
    if (((last_space != null) and (@as(c_int, last_space[@as(c_int, 1)]) >= @as(c_int, '1'))) and (@as(c_int, last_space[@as(c_int, 1)]) <= @as(c_int, '9'))) {
        var all_digits: bool = true;
        _ = &all_digits;
        {
            var p: [*c]const u8 = last_space + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
            _ = &p;
            while (@as(c_int, p.*) != 0) : (p += 1) {
                if ((@as(c_int, p.*) < @as(c_int, '0')) or (@as(c_int, p.*) > @as(c_int, '9'))) {
                    all_digits = false;
                    break;
                }
            }
        }
        if (all_digits) {
            var size: c_int = atoi(last_space + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))));
            _ = &size;
            if (size > @as(c_int, 4)) {
                _ = snprintf(last_space + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1))))), strlen(last_space + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))) +% @as(usize, 1), "%d", size - @as(c_int, 2));
                return copy;
            }
        }
    }
    free(@ptrCast(@alignCast(copy)));
    return strdup("sans 9");
}

pub fn acwm_launch_usage() callconv(.c) void {
    _ = fprintf(stderr, "Usage: acwm-launch [options]\n  -f, --font <pango font>     font description (default sans 10)\n  -w, --width <px>            logical window width\n  -r, --rows <n>              max visible rows\n  -o, --output <name>         output to show on\n  -d, --daemon                keep the launcher resident and activate it over a socket\n  -h, --help                  show this help\n");
}

pub fn acwm_launch_destroy() callconv(.c) void {
    {
        var i: usize = 0;
        _ = &i;
        while (i < m.entries_len) : (i +%= 1) {
            var e: [*c]struct_acwm_launch_entry = m.entries[i];
            _ = &e;
            free(@ptrCast(@alignCast(e.*.name)));
            free(@ptrCast(@alignCast(e.*.desc)));
            free(@ptrCast(@alignCast(e.*.icon)));
            free(@ptrCast(@alignCast(e.*.exec)));
            free(@ptrCast(@alignCast(e.*.exec_path)));
            {
                var j: usize = 0;
                _ = &j;
                while (j < e.*.ids_len) : (j +%= 1) {
                    free(@ptrCast(@alignCast(e.*.ids[j])));
                }
            }
            free(@ptrCast(@alignCast(e.*.ids)));
            if (e.*.icon_surface != null) {
                cairo_surface_destroy(e.*.icon_surface);
            }
            free(@ptrCast(@alignCast(e)));
        }
    }
    free(@ptrCast(@alignCast(m.entries)));
    {
        var i: usize = 0;
        _ = &i;
        while (i < m.toplevels_len) : (i +%= 1) {
            free(@ptrCast(@alignCast(m.toplevels[i].*.app_id)));
            free(@ptrCast(@alignCast(m.toplevels[i].*.title)));
            free(@ptrCast(@alignCast(m.toplevels[i])));
        }
    }
    free(@ptrCast(@alignCast(m.toplevels)));
    free(@ptrCast(@alignCast(m.filtered)));
    free(@ptrCast(@alignCast(m.font)));
    free(@ptrCast(@alignCast(m.desc_font)));
    free(@ptrCast(@alignCast(m.output_name)));
    if (m.layer_surface != null) {
        zwlr_layer_surface_v1_destroy(m.layer_surface);
        m.layer_surface = null;
    }
    if (m.surface != null) {
        wl_surface_destroy(m.surface);
        m.surface = null;
    }
    if (m.listen_fd >= 0) {
        _ = close(m.listen_fd);
        m.listen_fd = -1;
        _ = unlink(@ptrCast(&launch_socket_path));
        launch_socket_path_len = 0;
    }
    if (m.display != null) {
        _ = wl_display_flush(m.display);
    }
    if (m.pointer != null) {
        wl_pointer_destroy(m.pointer);
    }
    if (m.keyboard != null) {
        wl_keyboard_destroy(m.keyboard);
    }
    if (m.seat != null) {
        wl_seat_destroy(m.seat);
    }
    if (m.layer_shell != null) {
        zwlr_layer_shell_v1_destroy(m.layer_shell);
    }
    if (m.foreign_manager != null) {
        zwlr_foreign_toplevel_manager_v1_destroy(m.foreign_manager);
    }
    if (m.compositor != null) {
        wl_compositor_destroy(m.compositor);
    }
    if (m.shm != null) {
        wl_shm_destroy(m.shm);
    }
    if (m.registry != null) {
        wl_registry_destroy(m.registry);
    }
    var output: [*c]struct_acwm_launch_output = undefined;
    _ = &output;
    var tmp: [*c]struct_acwm_launch_output = undefined;
    _ = &tmp;
    {
        output = @ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast((&m.outputs).*.next))) - @intFromPtr(&@as(*allowzero @TypeOf(output.*), @ptrFromInt(0)).link)));
        tmp = @ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(output.*.link.next))) - @intFromPtr(&@as(*allowzero @TypeOf(tmp.*), @ptrFromInt(0)).link)));
        while ((&output.*.link) != (&m.outputs)) : ({
            output = tmp;
            tmp = @ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(output.*.link.next))) - @intFromPtr(&@as(*allowzero @TypeOf(tmp.*), @ptrFromInt(0)).link)));
        }) {
            wl_list_remove(&output.*.link);
            if (output.*.wl_output != null) {
                wl_output_destroy(output.*.wl_output);
            }
            free(@ptrCast(@alignCast(output.*.name)));
            free(@ptrCast(@alignCast(output)));
        }
    }
    if (m.xkb_state != null) {
        xkb_state_unref(m.xkb_state);
    }
    if (m.xkb_keymap != null) {
        xkb_keymap_unref(m.xkb_keymap);
    }
    if (m.xkb_ctx != null) {
        xkb_context_unref(m.xkb_ctx);
    }
    if (m.display != null) {
        wl_display_disconnect(m.display);
    }
}

fn launch_socket_path_init() bool {
    @memset(&launch_socket_path, 0);
    launch_socket_path_len = 0;
    const override = getenv("ACWM_LAUNCH_SOCKET");
    if (override != null and override[0] != 0) {
        const value = std.mem.span(override);
        if (value.len == 0 or value.len >= launch_socket_path.len) return false;
        @memcpy(launch_socket_path[0..value.len], value);
        launch_socket_path_len = value.len;
        return true;
    }
    const runtime = getenv("XDG_RUNTIME_DIR");
    if (runtime == null or runtime[0] == 0) return false;
    const base = std.mem.span(runtime);
    const suffix = "/acwm-launch.sock";
    if (base.len + suffix.len >= launch_socket_path.len) return false;
    @memcpy(launch_socket_path[0..base.len], base);
    @memcpy(launch_socket_path[base.len..][0..suffix.len], suffix);
    launch_socket_path_len = base.len + suffix.len;
    return true;
}

fn launch_sockaddr(addr: *struct_sockaddr_un) void {
    addr.* = std.mem.zeroes(struct_sockaddr_un);
    addr.sun_family = AF_UNIX;
    @memcpy(addr.sun_path[0..launch_socket_path_len], launch_socket_path[0..launch_socket_path_len]);
    addr.sun_path[launch_socket_path_len] = 0;
}

fn acwm_launch_service_request(cmd: u8) bool {
    if (!launch_socket_path_init()) return false;
    var addr: struct_sockaddr_un = undefined;
    launch_sockaddr(&addr);
    const fd = socket(AF_UNIX, SOCK_STREAM | SOCK_CLOEXEC, 0);
    if (fd < 0) return false;
    defer _ = close(fd);
    if (connect(fd, .{ .__sockaddr__ = @ptrCast(&addr) }, @sizeOf(struct_sockaddr_un)) < 0) return false;
    const buf = [1]u8{cmd};
    return send(fd, @ptrCast(&buf), buf.len, MSG_NOSIGNAL) == 1;
}

fn acwm_launch_service_listen() bool {
    if (!launch_socket_path_init()) return false;
    _ = unlink(@ptrCast(&launch_socket_path));
    var addr: struct_sockaddr_un = undefined;
    launch_sockaddr(&addr);
    const fd = socket(AF_UNIX, SOCK_STREAM | SOCK_CLOEXEC, 0);
    if (fd < 0) return false;
    if (bind(fd, .{ .__sockaddr__ = @ptrCast(&addr) }, @sizeOf(struct_sockaddr_un)) < 0) {
        _ = close(fd);
        return false;
    }
    if (listen(fd, 16) < 0) {
        _ = close(fd);
        _ = unlink(@ptrCast(&launch_socket_path));
        return false;
    }
    m.listen_fd = fd;
    return true;
}

fn acwm_launch_pick_output() void {
    m.output = null;
    m.scale = 0;
    var output: [*c]struct_acwm_launch_output = undefined;
    _ = &output;
    {
        output = @ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast((&m.outputs).*.next))) - @intFromPtr(&@as(*allowzero @TypeOf(output.*), @ptrFromInt(0)).link)));
        while ((&output.*.link) != (&m.outputs)) : (output = @ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(output.*.link.next))) - @intFromPtr(&@as(*allowzero @TypeOf(output.*), @ptrFromInt(0)).link)))) {
            if (((m.output_name != null) and (output.*.name != null)) and (strcmp(output.*.name, m.output_name) == @as(c_int, 0))) {
                m.output = output.*.wl_output;
                if (output.*.scale > @as(c_int, 0)) {
                    m.scale = output.*.scale;
                }
                break;
            }
        }
    }
    if (!(m.output != null)) {
        {
            output = @ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast((&m.outputs).*.next))) - @intFromPtr(&@as(*allowzero @TypeOf(output.*), @ptrFromInt(0)).link)));
            while ((&output.*.link) != (&m.outputs)) : (output = @ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(output.*.link.next))) - @intFromPtr(&@as(*allowzero @TypeOf(output.*), @ptrFromInt(0)).link)))) {
                m.output = output.*.wl_output;
                break;
            }
        }
        {
            output = @ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast((&m.outputs).*.next))) - @intFromPtr(&@as(*allowzero @TypeOf(output.*), @ptrFromInt(0)).link)));
            while ((&output.*.link) != (&m.outputs)) : (output = @ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(output.*.link.next))) - @intFromPtr(&@as(*allowzero @TypeOf(output.*), @ptrFromInt(0)).link)))) {
                if (output.*.scale > m.scale) {
                    m.scale = output.*.scale;
                }
            }
        }
    }
    if (m.scale <= 0) m.scale = 1;
}

fn acwm_launch_hide_surface() void {
    if (m.layer_surface != null) {
        zwlr_layer_surface_v1_destroy(m.layer_surface);
        m.layer_surface = null;
    }
    if (m.surface != null) {
        wl_surface_destroy(m.surface);
        m.surface = null;
    }
    m.configured = false;
    m.width = 0;
    m.height = 0;
    m.visible = false;
    m.input_len = 0;
    m.input[0] = 0;
    m.selected = 0;
    acwm_launch_refilter();
    if (m.display != null) _ = wl_display_flush(m.display);
}

fn acwm_launch_show_surface() void {
    if (m.visible or m.display == null) return;
    m.input_len = 0;
    m.input[0] = 0;
    m.selected = 0;
    if (m.foreign_manager != null) acwm_launch_toplevels_apply();
    acwm_launch_sort_entries();
    acwm_launch_refilter();
    m.configured = false;
    m.visible = true;
    acwm_launch_pick_output();
    acwm_launch_setup_surface();
    _ = wl_display_flush(m.display);
}

fn acwm_launch_close() void {
    if (m.daemon_mode) {
        acwm_launch_hide_surface();
    } else {
        m.running = false;
    }
}

pub fn client_main(arg_argc: c_int, arg_argv: [*c][*c]u8) c_int {
    var argc = arg_argc;
    _ = &argc;
    var argv = arg_argv;
    _ = &argv;
    _ = memset(@ptrCast(@alignCast(&m)), 0, @sizeOf(@TypeOf(m)));
    m.listen_fd = -1;
    m.font = strdup("sans 10");
    m.desc_font = acwm_launch_small_font(m.font);
    m.max_rows = 8;
    m.running = true;
    wl_list_init(&m.outputs);
    {
        var env: [*c]const u8 = undefined;
        _ = &env;
        if (((blk: {
            const tmp = getenv("ACWM_LAUNCH_FONT");
            env = tmp;
            break :blk tmp;
        }) != null) and (@as(c_int, env[@as(c_int, 0)]) != 0)) {
            free(@ptrCast(@alignCast(m.font)));
            m.font = strdup(env);
        }
        if (((blk: {
            const tmp = getenv("ACWM_LAUNCH_WIDTH");
            env = tmp;
            break :blk tmp;
        }) != null) and (@as(c_int, env[@as(c_int, 0)]) != 0)) {
            m.target_width = @bitCast(@as(c_int, atoi(env)));
        }
        if (((blk: {
            const tmp = getenv("ACWM_LAUNCH_MAX_ROWS");
            env = tmp;
            break :blk tmp;
        }) != null) and (@as(c_int, env[@as(c_int, 0)]) != 0)) {
            m.max_rows = atoi(env);
        }
    }
    if (m.target_width < @as(u32, 200)) {
        m.target_width = 440;
    }
    if (m.max_rows < @as(c_int, 1)) {
        m.max_rows = 1;
    }
    if (m.max_rows > @as(c_int, 20)) {
        m.max_rows = 20;
    }
    var opt: c_int = undefined;
    _ = &opt;
    {
        var ai: c_int = 1;
        while (ai < argc) : (ai += 1) {
            const arg = argv[@intCast(ai)];
            if (strcmp(arg, "--daemon") == 0 or strcmp(arg, "--service") == 0) {
                argv[@intCast(ai)] = @constCast("-d");
            }
        }
    }
    while ((blk: {
        const tmp = getopt(argc, argv, "df:w:r:o:h");
        opt = tmp;
        break :blk tmp;
    }) != -@as(c_int, 1)) {
        blk: {
            switch (opt) {
                @as(c_int, 'd') => {
                    m.daemon_mode = true;
                    break :blk;
                },
                @as(c_int, 'f') => {
                    free(@ptrCast(@alignCast(m.font)));
                    m.font = strdup(optarg);
                    free(@ptrCast(@alignCast(m.desc_font)));
                    m.desc_font = acwm_launch_small_font(m.font);
                    break :blk;
                },
                @as(c_int, 'w') => {
                    m.target_width = @bitCast(@as(c_int, atoi(optarg)));
                    break :blk;
                },
                @as(c_int, 'r') => {
                    m.max_rows = atoi(optarg);
                    break :blk;
                },
                @as(c_int, 'o') => {
                    free(@ptrCast(@alignCast(m.output_name)));
                    m.output_name = strdup(optarg);
                    break :blk;
                },
                @as(c_int, 'h') => {
                    acwm_launch_usage();
                    return EXIT_SUCCESS;
                },
                else => {
                    acwm_launch_usage();
                    return EXIT_FAILURE;
                },
            }
        }
    }
    if (m.target_width < @as(u32, 200)) {
        m.target_width = 440;
    }
    if (m.max_rows < @as(c_int, 1)) {
        m.max_rows = 1;
    }
    if (m.max_rows > @as(c_int, 20)) {
        m.max_rows = 20;
    }
    if (m.daemon_mode) {
        // A live service already owns the socket; don't start a second one.
        if (acwm_launch_service_request('p')) return EXIT_SUCCESS;
    } else if (acwm_launch_service_request('t')) {
        // Hand the request to the resident systemd/daemon instance.
        return EXIT_SUCCESS;
    }
    var sa: struct_sigaction = struct_sigaction{
        .__sigaction_handler = union_unnamed_31{
            .sa_handler = acwm_launch_signal,
        },
        .sa_mask = @import("std").mem.zeroes(__sigset_t),
        .sa_flags = 0,
        .sa_restorer = null,
    };
    _ = &sa;
    _ = sigemptyset(&sa.sa_mask);
    _ = sigaction(SIGINT, &sa, null);
    _ = sigaction(SIGTERM, &sa, null);
    m.xkb_ctx = xkb_context_new(XKB_CONTEXT_NO_FLAGS);
    m.display = wl_display_connect(null);
    if (!(m.display != null)) {
        _ = fprintf(stderr, "acwm-launch: failed to connect to the compositor\n");
        acwm_launch_destroy();
        return EXIT_FAILURE;
    }
    m.registry = wl_display_get_registry(m.display);
    _ = wl_registry_add_listener(m.registry, &registry_listener, null);
    _ = wl_display_roundtrip(m.display);
    _ = wl_display_roundtrip(m.display);
    if ((!(m.compositor != null) or !(m.shm != null)) or !(m.layer_shell != null)) {
        _ = fprintf(stderr, "acwm-launch: missing required compositor globals\n");
        acwm_launch_destroy();
        return EXIT_FAILURE;
    }
    acwm_launch_load_desktops();
    acwm_launch_load_appimages();
    if (m.foreign_manager != null) {
        _ = wl_display_roundtrip(m.display);
        _ = wl_display_roundtrip(m.display);
        _ = wl_display_roundtrip(m.display);
        acwm_launch_toplevels_apply();
    }
    acwm_launch_sort_entries();
    acwm_launch_refilter();
    acwm_launch_pick_output();
    if (m.daemon_mode) {
        if (!acwm_launch_service_listen()) {
            _ = fprintf(stderr, "acwm-launch: failed to listen on the activation socket\n");
            acwm_launch_destroy();
            return EXIT_FAILURE;
        }
    } else {
        m.visible = true;
        acwm_launch_setup_surface();
    }
    while (m.running) {
        if (wl_display_dispatch_pending(m.display) < @as(c_int, 0)) break;
        if ((wl_display_flush(m.display) < @as(c_int, 0)) and (__errno_location().* != EAGAIN)) break;
        var pfds: [2]struct_pollfd = undefined;
        _ = &pfds;
        pfds[0] = struct_pollfd{
            .fd = wl_display_get_fd(m.display),
            .events = POLLIN,
            .revents = 0,
        };
        var nfds: c_.nfds_t = 1;
        if (m.listen_fd >= 0) {
            pfds[1] = struct_pollfd{
                .fd = m.listen_fd,
                .events = POLLIN,
                .revents = 0,
            };
            nfds = 2;
        }
        var ret: c_int = poll(&pfds, nfds, 30000);
        _ = &ret;
        if (ret == @as(c_int, 0)) {} else if (ret < @as(c_int, 0)) {
            if (__errno_location().* == EINTR) continue;
            break;
        }
        if ((@as(c_int, pfds[0].revents) & (POLLIN | POLLERR | POLLHUP)) != 0) {
            if (wl_display_dispatch(m.display) < @as(c_int, 0)) break;
        }
        if (nfds > 1 and (@as(c_int, pfds[1].revents) & POLLIN) != 0) {
            var peer: struct_sockaddr_un = undefined;
            var peer_len: c_.socklen_t = @sizeOf(struct_sockaddr_un);
            const cfd = accept(m.listen_fd, .{ .__sockaddr__ = @ptrCast(&peer) }, &peer_len);
            if (cfd >= @as(c_int, 0)) {
                var cmd: [8]u8 = undefined;
                const n = recv(cfd, @ptrCast(&cmd), cmd.len, 0);
                _ = close(cfd);
                if (n > 0) {
                    if (cmd[0] == 's') {
                        acwm_launch_show_surface();
                    } else if (cmd[0] == 'h') {
                        if (m.visible) acwm_launch_hide_surface();
                    } else if (cmd[0] == 't') {
                        if (m.visible) acwm_launch_hide_surface() else acwm_launch_show_surface();
                    }
                }
            }
        }
        if (!m.running) break;
    }
    acwm_launch_destroy();
    return EXIT_SUCCESS;
}

pub fn main(init: std.process.Init) u8 {
    const args = init.minimal.args.vector;
    const argv: [*c][*c]u8 = @ptrCast(@constCast(args.ptr));
    return @intCast(client_main(@intCast(args.len), argv));
}

const client_allocator = std.heap.c_allocator;

fn acwm_launch_load_desktop_file(path: [*c]const u8) callconv(.c) void {
    const file = c_.fopen(path, "r") orelse return;
    defer _ = c_.fclose(file);

    var line: [*c]u8 = null;
    var line_size: usize = 0;
    defer c_.free(@ptrCast(line));

    var in_entry = false;
    // Use C pointers (which are inherently nullable), not Zig optional
    // pointers: an optional's null payload is undefined and casting it to
    // free() passes garbage to free(). Keeping these as [*c]u8 makes
    // free(NULL) work exactly like the C original.
    var t_type: [*c]u8 = null;
    var t_name: [*c]u8 = null;
    var t_comment: [*c]u8 = null;
    var t_generic: [*c]u8 = null;
    var t_icon: [*c]u8 = null;
    var t_exec: [*c]u8 = null;
    var t_tryexec: [*c]u8 = null;
    var t_wmclass: [*c]u8 = null;
    defer c_.free(@ptrCast(t_type));
    defer c_.free(@ptrCast(t_name));
    defer c_.free(@ptrCast(t_comment));
    defer c_.free(@ptrCast(t_generic));
    defer c_.free(@ptrCast(t_icon));
    defer c_.free(@ptrCast(t_exec));
    defer c_.free(@ptrCast(t_tryexec));
    defer c_.free(@ptrCast(t_wmclass));

    var t_terminal = false;
    var t_skip = false;
    var t_onlyshow = false;
    var t_onlyshow_ok = false;
    var t_notshow = false;
    var t_notshow_hit = false;

    while (c_.getline(&line, &line_size, file) != -1) {
        var n = c_.strlen(line);
        while (n > 0 and (line[n - 1] == '\n' or line[n - 1] == '\r')) {
            n -= 1;
            line[n] = 0;
        }
        const text = line;
        if (text[0] == '[') {
            if (in_entry) break;
            if (c_.strncmp(text, "[Desktop Entry]", 15) == 0) in_entry = true;
            continue;
        }
        if (!in_entry or text[0] == '#' or text[0] == 0) continue;

        const eq = c_.strchr(text, '=');
        const sep = c_.strchr(text, ':');
        var val: [*c]u8 = null;
        var key_len: usize = 0;
        if (eq != null and (sep == null or @intFromPtr(eq) < @intFromPtr(sep))) {
            val = eq + 1;
            key_len = @intFromPtr(eq) - @intFromPtr(text);
        } else if (sep != null) {
            val = sep + 1;
            if (val[0] == ':') val = val + 1;
            key_len = @intFromPtr(sep) - @intFromPtr(text);
        } else continue;
        if (val == null) continue;
        const key = c_.strndup(text, key_len) orelse continue;
        defer c_.free(@ptrCast(key));

        if (c_.strcmp(key, "Type") == 0) {
            c_.free(@ptrCast(t_type));
            t_type = c_.strdup(val);
            if (!acwm_launch_str_ieq(val, "application")) t_skip = true;
        } else if (c_.strcmp(key, "Hidden") == 0 or c_.strcmp(key, "NoDisplay") == 0) {
            if (acwm_launch_str_ieq(val, "true")) t_skip = true;
        } else if (c_.strcmp(key, "Name") == 0) {
            c_.free(@ptrCast(t_name));
            t_name = c_.strdup(val);
        } else if (c_.strcmp(key, "Comment") == 0) {
            c_.free(@ptrCast(t_comment));
            t_comment = c_.strdup(val);
        } else if (c_.strcmp(key, "GenericName") == 0) {
            c_.free(@ptrCast(t_generic));
            t_generic = c_.strdup(val);
        } else if (c_.strcmp(key, "Icon") == 0) {
            c_.free(@ptrCast(t_icon));
            t_icon = c_.strdup(val);
        } else if (c_.strcmp(key, "Exec") == 0) {
            c_.free(@ptrCast(t_exec));
            t_exec = c_.strdup(val);
        } else if (c_.strcmp(key, "TryExec") == 0) {
            c_.free(@ptrCast(t_tryexec));
            t_tryexec = c_.strdup(val);
        } else if (c_.strcmp(key, "StartupWMClass") == 0) {
            c_.free(@ptrCast(t_wmclass));
            t_wmclass = c_.strdup(val);
        } else if (c_.strcmp(key, "Terminal") == 0) {
            t_terminal = acwm_launch_str_ieq(val, "true");
        } else if (c_.strcmp(key, "OnlyShowIn") == 0) {
            t_onlyshow = true;
            t_onlyshow_ok = acwm_launch_desktop_group_filter(val);
        } else if (c_.strcmp(key, "NotShowIn") == 0) {
            t_notshow = true;
            t_notshow_hit = acwm_launch_desktop_group_filter(val);
        }
    }

    if (t_skip or t_name == null or t_name[0] == 0 or t_exec == null or t_exec[0] == 0 or
        (t_onlyshow and !t_onlyshow_ok) or (t_notshow and t_notshow_hit)) return;

    if (t_tryexec != null and t_tryexec[0] != 0) {
        if (!acwm_launch_try_exec_ok(t_tryexec)) return;
    }

    if (acwm_launch_entry_dup(m.entries, m.entries_len, t_exec, t_name)) return;

    const e = acwm_launch_entry_new();
    if (e == null) return;
    e.*.name = t_name;
    t_name = null;
    e.*.exec = t_exec;
    t_exec = null;
    e.*.exec_path = c_.strdup(path);
    e.*.icon = t_icon;
    t_icon = null;
    const desc_src: [*c]const u8 = if (t_comment != null and t_comment[0] != 0)
        t_comment
    else if (t_generic != null and t_generic[0] != 0)
        t_generic
    else
        "";
    e.*.desc = c_.strdup(desc_src);
    e.*.terminal = t_terminal;

    acwm_launch_add_id(e, t_wmclass);
    acwm_launch_add_id(e, e.*.name);

    {
        const first = c_.strdup(e.*.exec);
        defer c_.free(@ptrCast(first));
        var end: [*c]u8 = first;
        while (end[0] != 0 and end[0] != ' ' and end[0] != '\t') end += 1;
        var src: [*c]const u8 = first;
        const slash = c_.strrchr(first, '/');
        if (slash != null) src = slash.? + 1;
        const word_len = c_.strlen(src);
        const token = c_.malloc(word_len + 1);
        if (token != null) {
            const t: [*c]u8 = @ptrCast(token);
            _ = c_.memcpy(t, @ptrCast(src), word_len);
            t[word_len] = 0;
            if (acwm_launch_str_eq(t, "flatpak") or acwm_launch_str_eq(t, "sh")) {
                const rest = c_.strdup(end);
                defer c_.free(@ptrCast(rest));
                var save: [*c]u8 = null;
                var tok = c_.strtok_r(rest, " \t", &save);
                var after_run = acwm_launch_str_eq(t, "sh");
                while (tok != null) {
                    if (acwm_launch_str_eq(tok, "run")) {
                        after_run = true;
                    } else if (after_run and tok[0] != '-') break;
                    tok = c_.strtok_r(null, " \t", &save);
                }
                c_.free(@ptrCast(t));
                if (tok != null and after_run) {
                    const dup = c_.strdup(tok);
                    acwm_launch_add_id(e, dup);
                    c_.free(@ptrCast(dup));
                }
            } else {
                acwm_launch_add_id(e, t);
                c_.free(@ptrCast(t));
            }
        }
    }

    {
        const base = if (c_.strrchr(path, '/')) |s| s + 1 else path;
        const dot = c_.strrchr(base, '.');
        const len = if (dot) |d| @as(usize, @intCast(@intFromPtr(d) - @intFromPtr(base))) else c_.strlen(base);
        const file_name = c_.strndup(base, len);
        acwm_launch_add_id(e, file_name);
        c_.free(@ptrCast(file_name));
    }
}

fn acwm_launch_exec_parse(exec: [*c]const u8, name: [*c]const u8, desktop_path: [*c]const u8) callconv(.c) [*c][*c]u8 {
    if (exec == null or exec[0] == 0) return null;
    const text = std.mem.span(exec);
    const subst_name = if (name != null) std.mem.span(name) else "";
    const subst_path = if (desktop_path != null) std.mem.span(desktop_path) else "";

    var argv: std.ArrayList([*c]u8) = .empty;

    var i: usize = 0;
    while (i < text.len) {
        while (i < text.len and (text[i] == ' ' or text[i] == '\t')) i += 1;
        if (i >= text.len) break;

        var token: std.ArrayList(u8) = .empty;
        defer token.deinit(client_allocator);

        while (i < text.len and text[i] != ' ' and text[i] != '\t') {
            const ch = text[i];
            if (ch == '"') {
                i += 1;
                while (i < text.len and text[i] != '"') {
                    if (text[i] == '\\' and i + 1 < text.len and (text[i + 1] == '"' or text[i + 1] == '\\')) i += 1;
                    token.append(client_allocator, text[i]) catch return finishArgv(&argv);
                    i += 1;
                }
                if (i < text.len and text[i] == '"') i += 1;
                continue;
            }
            if (ch == '\\' and i + 1 < text.len) {
                i += 1;
                token.append(client_allocator, text[i]) catch return finishArgv(&argv);
                i += 1;
                continue;
            }
            if (ch == '%' and i + 1 < text.len) {
                const code = text[i + 1];
                if (code == '%') {
                    token.append(client_allocator, '%') catch return finishArgv(&argv);
                    i += 2;
                    continue;
                }
                const drop = code == 'f' or code == 'F' or code == 'u' or code == 'U' or code == 'd' or code == 'D' or code == 'n' or code == 'N' or code == 'i' or code == 'v' or code == 'm';
                if (drop) {
                    i += 2;
                    continue;
                }
                const sub: []const u8 = if (code == 'c') subst_name else if (code == 'k') subst_path else "";
                token.appendSlice(client_allocator, sub) catch return finishArgv(&argv);
                i += 2;
                continue;
            }
            token.append(client_allocator, ch) catch return finishArgv(&argv);
            i += 1;
        }

        if (token.items.len == 0) continue;
        const z = client_allocator.allocSentinel(u8, token.items.len, 0) catch break;
        @memcpy(z[0..token.items.len], token.items);
        argv.append(client_allocator, @ptrCast(z.ptr)) catch {
            client_allocator.free(z);
            break;
        };
        if (i >= text.len) break;
    }
    return finishArgv(&argv);
}

fn finishArgv(argv: *std.ArrayList([*c]u8)) [*c][*c]u8 {
    defer argv.deinit(client_allocator);
    if (argv.items.len == 0) return null;
    const out = client_allocator.alloc([*c]u8, argv.items.len + 1) catch {
        for (argv.items) |item| free(@ptrCast(@alignCast(item)));
        return null;
    };
    @memcpy(out[0..argv.items.len], argv.items);
    out[argv.items.len] = null;
    return @ptrCast(out.ptr);
}
