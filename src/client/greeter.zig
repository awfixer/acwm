//! Native Zig port of acwm-greeter/acwm-greeter.c (C Wayland client API via client_ffi).

const std = @import("std");
const c_ = @import("client_ffi");
const struct_xkb_context = c_.struct_xkb_context;
const struct_xkb_keymap = c_.struct_xkb_keymap;
const struct_xkb_state = c_.struct_xkb_state;
const enum_xkb_keymap_compile_flags = c_.enum_xkb_keymap_compile_flags;
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const CAIRO_FORMAT_ARGB32 = c_.CAIRO_FORMAT_ARGB32;
const CAIRO_OPERATOR_OVER = c_.CAIRO_OPERATOR_OVER;
const EXIT_FAILURE = c_.EXIT_FAILURE;
const EXIT_SUCCESS = c_.EXIT_SUCCESS;
const MAP_PRIVATE = c_.MAP_PRIVATE;
const MAP_SHARED = c_.MAP_SHARED;
const MFD_CLOEXEC = c_.MFD_CLOEXEC;
const MSG_NOSIGNAL = c_.MSG_NOSIGNAL;
const PANGO_ELLIPSIZE_END = c_.PANGO_ELLIPSIZE_END;
const PF_LOCAL = c_.PF_LOCAL;
const PROT_READ = c_.PROT_READ;
const PROT_WRITE = c_.PROT_WRITE;
const PangoFontDescription = c_.PangoFontDescription;
const PangoLayout = c_.PangoLayout;
const SIGINT = c_.SIGINT;
const SIGPIPE = c_.SIGPIPE;
const SIGTERM = c_.SIGTERM;
const SOCK_CLOEXEC = c_.SOCK_CLOEXEC;
const SOCK_STREAM = c_.SOCK_STREAM;
const WL_BUFFER_DESTROY = c_.WL_BUFFER_DESTROY;
const WL_COMPOSITOR_CREATE_SURFACE = c_.WL_COMPOSITOR_CREATE_SURFACE;
const WL_DISPLAY_GET_REGISTRY = c_.WL_DISPLAY_GET_REGISTRY;
const WL_KEYBOARD_KEYMAP_FORMAT_XKB_V1 = c_.WL_KEYBOARD_KEYMAP_FORMAT_XKB_V1;
const WL_KEYBOARD_KEY_STATE_PRESSED = c_.WL_KEYBOARD_KEY_STATE_PRESSED;
const WL_REGISTRY_BIND = c_.WL_REGISTRY_BIND;
const WL_SEAT_CAPABILITY_KEYBOARD = c_.WL_SEAT_CAPABILITY_KEYBOARD;
const WL_SEAT_GET_KEYBOARD = c_.WL_SEAT_GET_KEYBOARD;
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
const XKB_KEY_Escape = c_.XKB_KEY_Escape;
const XKB_KEY_KP_Enter = c_.XKB_KEY_KP_Enter;
const XKB_KEY_NoSymbol = c_.XKB_KEY_NoSymbol;
const XKB_KEY_Return = c_.XKB_KEY_Return;
const XKB_KEY_u = c_.XKB_KEY_u;
const XKB_STATE_MODS_EFFECTIVE = c_.XKB_STATE_MODS_EFFECTIVE;
const ZWLR_LAYER_SHELL_V1_GET_LAYER_SURFACE = c_.ZWLR_LAYER_SHELL_V1_GET_LAYER_SURFACE;
const ZWLR_LAYER_SHELL_V1_LAYER_OVERLAY = c_.ZWLR_LAYER_SHELL_V1_LAYER_OVERLAY;
const ZWLR_LAYER_SURFACE_V1_ACK_CONFIGURE = c_.ZWLR_LAYER_SURFACE_V1_ACK_CONFIGURE;
const ZWLR_LAYER_SURFACE_V1_ANCHOR_BOTTOM = c_.ZWLR_LAYER_SURFACE_V1_ANCHOR_BOTTOM;
const ZWLR_LAYER_SURFACE_V1_ANCHOR_LEFT = c_.ZWLR_LAYER_SURFACE_V1_ANCHOR_LEFT;
const ZWLR_LAYER_SURFACE_V1_ANCHOR_RIGHT = c_.ZWLR_LAYER_SURFACE_V1_ANCHOR_RIGHT;
const ZWLR_LAYER_SURFACE_V1_ANCHOR_TOP = c_.ZWLR_LAYER_SURFACE_V1_ANCHOR_TOP;
const ZWLR_LAYER_SURFACE_V1_DESTROY = c_.ZWLR_LAYER_SURFACE_V1_DESTROY;
const ZWLR_LAYER_SURFACE_V1_KEYBOARD_INTERACTIVITY_EXCLUSIVE = c_.ZWLR_LAYER_SURFACE_V1_KEYBOARD_INTERACTIVITY_EXCLUSIVE;
const ZWLR_LAYER_SURFACE_V1_SET_ANCHOR = c_.ZWLR_LAYER_SURFACE_V1_SET_ANCHOR;
const ZWLR_LAYER_SURFACE_V1_SET_EXCLUSIVE_ZONE = c_.ZWLR_LAYER_SURFACE_V1_SET_EXCLUSIVE_ZONE;
const ZWLR_LAYER_SURFACE_V1_SET_KEYBOARD_INTERACTIVITY = c_.ZWLR_LAYER_SURFACE_V1_SET_KEYBOARD_INTERACTIVITY;
const __CONST_SOCKADDR_ARG = c_.__CONST_SOCKADDR_ARG;
const __errno_location = c_.__errno_location;
const __sighandler_t = c_.__sighandler_t;
const cJSON = c_.cJSON;
const cJSON_AddItemToArray = c_.cJSON_AddItemToArray;
const cJSON_AddItemToObject = c_.cJSON_AddItemToObject;
const cJSON_AddStringToObject = c_.cJSON_AddStringToObject;
const cJSON_CreateArray = c_.cJSON_CreateArray;
const cJSON_CreateObject = c_.cJSON_CreateObject;
const cJSON_CreateString = c_.cJSON_CreateString;
const cJSON_Delete = c_.cJSON_Delete;
const cJSON_GetArrayItem = c_.cJSON_GetArrayItem;
const cJSON_GetArraySize = c_.cJSON_GetArraySize;
const cJSON_GetObjectItemCaseSensitive = c_.cJSON_GetObjectItemCaseSensitive;
const cJSON_IsBool = c_.cJSON_IsBool;
const cJSON_IsString = c_.cJSON_IsString;
const cJSON_IsTrue = c_.cJSON_IsTrue;
const cJSON_Parse = c_.cJSON_Parse;
const cJSON_PrintUnformatted = c_.cJSON_PrintUnformatted;
const cairo_create = c_.cairo_create;
const cairo_destroy = c_.cairo_destroy;
const cairo_fill = c_.cairo_fill;
const cairo_image_surface_create_for_data = c_.cairo_image_surface_create_for_data;
const cairo_move_to = c_.cairo_move_to;
const cairo_rectangle = c_.cairo_rectangle;
const cairo_set_line_width = c_.cairo_set_line_width;
const cairo_set_operator = c_.cairo_set_operator;
const cairo_set_source_rgba = c_.cairo_set_source_rgba;
const cairo_stroke = c_.cairo_stroke;
const cairo_surface_destroy = c_.cairo_surface_destroy;
const cairo_surface_flush = c_.cairo_surface_flush;
const cairo_surface_t = c_.cairo_surface_t;
const cairo_t = c_.cairo_t;
const calloc = c_.calloc;
const close = c_.close;
const connect = c_.connect;
const fprintf = c_.fprintf;
const free = c_.free;
const ftruncate = c_.ftruncate;
const g_object_unref = c_.g_object_unref;
const getenv = c_.getenv;
const link = c_.link;
const malloc = c_.malloc;
const memchr = c_.memchr;
const memcpy = c_.memcpy;
const memfd_create = c_.memfd_create;
const memmove = c_.memmove;
const memset = c_.memset;
const mmap = c_.mmap;
const munmap = c_.munmap;
const pango_cairo_create_layout = c_.pango_cairo_create_layout;
const pango_cairo_show_layout = c_.pango_cairo_show_layout;
const pango_font_description_free = c_.pango_font_description_free;
const pango_font_description_from_string = c_.pango_font_description_from_string;
const pango_layout_get_pixel_size = c_.pango_layout_get_pixel_size;
const pango_layout_set_ellipsize = c_.pango_layout_set_ellipsize;
const pango_layout_set_font_description = c_.pango_layout_set_font_description;
const pango_layout_set_single_paragraph_mode = c_.pango_layout_set_single_paragraph_mode;
const pango_layout_set_text = c_.pango_layout_set_text;
const printf = c_.printf;
const recv = c_.recv;
const send = c_.send;
const signal = c_.signal;
const snprintf = c_.snprintf;
const socket = c_.socket;
const strcmp = c_.strcmp;
const strerror = c_.strerror;
const strlen = c_.strlen;
const struct_sockaddr_un = c_.struct_sockaddr_un;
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
const struct_wl_proxy = c_.struct_wl_proxy;
const struct_wl_registry = c_.struct_wl_registry;
const struct_wl_registry_listener = c_.struct_wl_registry_listener;
const struct_wl_seat = c_.struct_wl_seat;
const struct_wl_seat_listener = c_.struct_wl_seat_listener;
const struct_wl_shm = c_.struct_wl_shm;
const struct_wl_shm_pool = c_.struct_wl_shm_pool;
const struct_wl_surface = c_.struct_wl_surface;
const struct_zwlr_layer_shell_v1 = c_.struct_zwlr_layer_shell_v1;
const struct_zwlr_layer_surface_v1 = c_.struct_zwlr_layer_surface_v1;
const struct_zwlr_layer_surface_v1_listener = c_.struct_zwlr_layer_surface_v1_listener;
const truncate = c_.truncate;
const wl_buffer = c_.wl_buffer;
const wl_display_connect = c_.wl_display_connect;
const wl_display_disconnect = c_.wl_display_disconnect;
const wl_display_dispatch = c_.wl_display_dispatch;
const wl_display_roundtrip = c_.wl_display_roundtrip;
const wl_list_init = c_.wl_list_init;
const wl_list_insert = c_.wl_list_insert;
const wl_output = c_.wl_output;
const wl_proxy_add_listener = c_.wl_proxy_add_listener;
const wl_proxy_get_version = c_.wl_proxy_get_version;
const wl_proxy_marshal_flags = c_.wl_proxy_marshal_flags;
const xkb_context_new = c_.xkb_context_new;
const xkb_keymap = c_.xkb_keymap;
const xkb_keymap_new_from_buffer = c_.xkb_keymap_new_from_buffer;
const xkb_keymap_unref = c_.xkb_keymap_unref;
const xkb_keysym_t = c_.xkb_keysym_t;
const xkb_keysym_to_utf8 = c_.xkb_keysym_to_utf8;
const xkb_state = c_.xkb_state;
const xkb_state_key_get_one_sym = c_.xkb_state_key_get_one_sym;
const xkb_state_mod_name_is_active = c_.xkb_state_mod_name_is_active;
const xkb_state_new = c_.xkb_state_new;
const xkb_state_unref = c_.xkb_state_unref;
const xkb_state_update_mask = c_.xkb_state_update_mask;
const struct_wl_list = c_.struct_wl_list;

pub extern const wl_buffer_interface: struct_wl_interface;
pub extern const wl_compositor_interface: struct_wl_interface;
pub extern const wl_keyboard_interface: struct_wl_interface;
pub extern const wl_output_interface: struct_wl_interface;
pub extern const wl_registry_interface: struct_wl_interface;
pub extern const wl_seat_interface: struct_wl_interface;
pub extern const wl_shm_interface: struct_wl_interface;
pub extern const wl_shm_pool_interface: struct_wl_interface;
pub extern const wl_surface_interface: struct_wl_interface;
pub extern const zwlr_layer_shell_v1_interface: struct_wl_interface;
pub extern const zwlr_layer_surface_v1_interface: struct_wl_interface;

pub const ST_USERNAME: c_int = 0;

pub const ST_PASSWORD: c_int = 1;

pub const ST_WAIT: c_int = 2;

pub const enum_greeter_ui_state = c_uint;

pub const AUTH_KIND_NONE: c_int = 0;

pub const AUTH_KIND_ERROR: c_int = 1;

pub const AUTH_KIND_INFO: c_int = 2;

pub const AUTH_KIND_AUTH_MSG: c_int = 3;

pub const enum_greeter_auth_kind = c_uint;

pub const struct_greeter_buffer = extern struct {
    wl_buffer: ?*struct_wl_buffer = null,
    data: ?*anyopaque = null,
    size: usize = 0,
    width: c_int = 0,
    height: c_int = 0,
    release: struct_wl_buffer_listener = @import("std").mem.zeroes(struct_wl_buffer_listener),
};

pub const struct_greeter_output = extern struct {
    wl_output: ?*struct_wl_output = null,
    global_name: u32 = 0,
    scale: i32 = 0,
    link: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
};

pub const struct_greeter_state = extern struct {
    display: ?*struct_wl_display = null,
    registry: ?*struct_wl_registry = null,
    compositor: ?*struct_wl_compositor = null,
    shm: ?*struct_wl_shm = null,
    layer_shell: ?*struct_zwlr_layer_shell_v1 = null,
    seat: ?*struct_wl_seat = null,
    keyboard: ?*struct_wl_keyboard = null,
    outputs: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    scale: i32 = 0,
    surface: ?*struct_wl_surface = null,
    layer_surface: ?*struct_zwlr_layer_surface_v1 = null,
    width: u32 = 0,
    height: u32 = 0,
    configured: bool = false,
    xkb_ctx: ?*struct_xkb_context = null,
    xkb_keymap: ?*struct_xkb_keymap = null,
    xkb_state: ?*struct_xkb_state = null,
    font: [*c]u8 = null,
    greetd_fd: c_int = 0,
    greetd_buf: [8192]u8 = @import("std").mem.zeroes([8192]u8),
    greetd_len: usize = 0,
    state: enum_greeter_ui_state = @import("std").mem.zeroes(enum_greeter_ui_state),
    username: [128]u8 = @import("std").mem.zeroes([128]u8),
    username_len: usize = 0,
    password: [128]u8 = @import("std").mem.zeroes([128]u8),
    password_len: usize = 0,
    message: [512]u8 = @import("std").mem.zeroes([512]u8),
    message_kind: enum_greeter_auth_kind = @import("std").mem.zeroes(enum_greeter_auth_kind),
    input_secret: bool = true,
    running: bool = false,
};

pub const keyboard_listener: struct_wl_keyboard_listener = struct_wl_keyboard_listener{
    .keymap = greeter_keyboard_keymap,
    .enter = greeter_keyboard_enter,
    .leave = greeter_keyboard_leave,
    .key = greeter_keyboard_key,
    .modifiers = greeter_keyboard_modifiers,
    .repeat_info = greeter_keyboard_repeat_info,
};

pub const seat_listener: struct_wl_seat_listener = struct_wl_seat_listener{
    .capabilities = seat_handle_capabilities,
    .name = seat_handle_name,
};

pub const output_listener: struct_wl_output_listener = struct_wl_output_listener{
    .geometry = output_handle_geometry,
    .mode = output_handle_mode,
    .done = output_handle_done,
    .scale = output_handle_scale,
    .name = output_handle_name,
    .description = output_handle_description,
};

pub const layer_surface_listener: struct_zwlr_layer_surface_v1_listener = struct_zwlr_layer_surface_v1_listener{
    .configure = layer_surface_configure,
    .closed = layer_surface_closed,
};

pub const registry_listener: struct_wl_registry_listener = struct_wl_registry_listener{
    .global = registry_handle_global,
    .global_remove = registry_handle_global_remove,
};

pub const GREETER_NAMESPACE = "acwm-greeter";

pub const GREETER_PAD = @as(c_int, 18);

pub const GREETER_PANEL_W = @as(c_int, 480);

pub const GREETER_INPUT_H = @as(c_int, 46);

pub const GREETER_ROW_H = @as(c_int, 34);

pub const GREETER_MAX_INPUT = @as(c_int, 128);

pub const GREETER_COL_BACKDROP = __helpers.promoteIntLiteral(c_int, 0x050505b8, .hex);

pub const GREETER_COL_PANEL = __helpers.promoteIntLiteral(c_int, 0x111318f2, .hex);

pub const GREETER_COL_BORDER = __helpers.promoteIntLiteral(c_int, 0x2a2e37ff, .hex);

pub const GREETER_COL_TEXT = __helpers.promoteIntLiteral(c_int, 0xd7dae2ff, .hex);

pub const GREETER_COL_DIM = __helpers.promoteIntLiteral(c_int, 0x8a8f9cff, .hex);

pub const GREETER_COL_ACCENT = __helpers.promoteIntLiteral(c_int, 0x7aa2f7ff, .hex);

pub const GREETER_COL_ERROR = __helpers.promoteIntLiteral(c_int, 0xf7768eff, .hex);

pub const greeter_ui_state = enum_greeter_ui_state;

pub const greeter_auth_kind = enum_greeter_auth_kind;

pub const greeter_buffer = struct_greeter_buffer;

pub const greeter_output = struct_greeter_output;

pub const greeter_state = struct_greeter_state;

pub extern var stderr: ?*c_.FILE;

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

pub fn wl_seat_get_keyboard(arg_wl_seat_1: ?*struct_wl_seat) callconv(.c) ?*struct_wl_keyboard {
    var wl_seat_1 = arg_wl_seat_1;
    _ = &wl_seat_1;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_seat_1)), WL_SEAT_GET_KEYBOARD, &wl_keyboard_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_seat_1))), 0, @as(?*anyopaque, null));
    return @ptrCast(@alignCast(id));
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

pub fn wl_output_add_listener(arg_wl_output_1: ?*struct_wl_output, arg_listener: [*c]const struct_wl_output_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_output_1)), @ptrCast(@alignCast(@constCast(listener))), data);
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

pub fn zwlr_layer_surface_v1_add_listener(arg_zwlr_layer_surface_v1_1: ?*struct_zwlr_layer_surface_v1, arg_listener: [*c]const struct_zwlr_layer_surface_v1_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var zwlr_layer_surface_v1_1 = arg_zwlr_layer_surface_v1_1;
    _ = &zwlr_layer_surface_v1_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(zwlr_layer_surface_v1_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}

pub fn zwlr_layer_surface_v1_set_anchor(arg_zwlr_layer_surface_v1_1: ?*struct_zwlr_layer_surface_v1, arg_anchor: u32) callconv(.c) void {
    var zwlr_layer_surface_v1_1 = arg_zwlr_layer_surface_v1_1;
    _ = &zwlr_layer_surface_v1_1;
    var anchor = arg_anchor;
    _ = &anchor;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwlr_layer_surface_v1_1)), ZWLR_LAYER_SURFACE_V1_SET_ANCHOR, null, wl_proxy_get_version(@ptrCast(@alignCast(zwlr_layer_surface_v1_1))), 0, anchor);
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

pub var m: struct_greeter_state = @import("std").mem.zeroes(struct_greeter_state);

pub fn handle_buffer_release(arg_data: ?*anyopaque, arg_wl_buffer_1: ?*struct_wl_buffer) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var wl_buffer_1 = arg_wl_buffer_1;
    _ = &wl_buffer_1;
    var buffer: [*c]struct_greeter_buffer = @ptrCast(@alignCast(data));
    _ = &buffer;
    wl_buffer_destroy(buffer.*.wl_buffer);
    _ = munmap(buffer.*.data, buffer.*.size);
    free(@ptrCast(@alignCast(buffer)));
}

pub fn greeter_buffer_create(arg_width: c_int, arg_height: c_int) callconv(.c) [*c]struct_greeter_buffer {
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    var stride: c_int = width * @as(c_int, 4);
    _ = &stride;
    var size: c_int = stride * height;
    _ = &size;
    var fd: c_int = memfd_create("acwm-greeter", MFD_CLOEXEC);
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
    var buffer: [*c]struct_greeter_buffer = undefined;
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

pub fn greeter_layout(arg_cr: ?*cairo_t, arg_text: [*c]const u8) callconv(.c) ?*PangoLayout {
    var cr = arg_cr;
    _ = &cr;
    var text = arg_text;
    _ = &text;
    var layout: ?*PangoLayout = pango_cairo_create_layout(cr);
    _ = &layout;
    var desc: ?*PangoFontDescription = pango_font_description_from_string(m.font);
    _ = &desc;
    pango_layout_set_font_description(layout, desc);
    pango_font_description_free(desc);
    pango_layout_set_text(layout, if (text != null) text else @as([*c]const u8, @ptrCast(@alignCast(@constCast("")))), -@as(c_int, 1));
    pango_layout_set_single_paragraph_mode(layout, @intFromBool(true));
    pango_layout_set_ellipsize(layout, PANGO_ELLIPSIZE_END);
    return layout;
}

pub fn greeter_draw_text(arg_cr: ?*cairo_t, arg_text: [*c]const u8, arg_x: f64, arg_y: f64, arg_color: u32) callconv(.c) void {
    var cr = arg_cr;
    _ = &cr;
    var text = arg_text;
    _ = &text;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    var color = arg_color;
    _ = &color;
    var r: f64 = undefined;
    _ = &r;
    var g: f64 = undefined;
    _ = &g;
    var b: f64 = undefined;
    _ = &b;
    var a: f64 = undefined;
    _ = &a;
    rgba_to_cairo(color, &r, &g, &b, &a);
    cairo_set_source_rgba(cr, r, g, b, a);
    var layout: ?*PangoLayout = greeter_layout(cr, text);
    _ = &layout;
    cairo_move_to(cr, x, y);
    pango_cairo_show_layout(cr, layout);
    g_object_unref(@ptrCast(@alignCast(layout)));
}

pub fn greeter_text_width(arg_cr: ?*cairo_t, arg_text: [*c]const u8) callconv(.c) c_int {
    var cr = arg_cr;
    _ = &cr;
    var text = arg_text;
    _ = &text;
    var layout: ?*PangoLayout = greeter_layout(cr, text);
    _ = &layout;
    var w: c_int = 0;
    _ = &w;
    pango_layout_get_pixel_size(layout, &w, null);
    g_object_unref(@ptrCast(@alignCast(layout)));
    return w;
}

/// Upper bound on a single greetd IPC message (request or reply).
const GREETD_MSG_MAX: usize = 1 << 20;

fn greetd_write_all(buf: [*]const u8, len: usize) bool {
    var off: usize = 0;
    while (off < len) {
        const n = send(m.greetd_fd, @ptrCast(@alignCast(buf + off)), len - off, MSG_NOSIGNAL);
        if (n <= @as(isize, 0)) {
            _ = fprintf(stderr, "acwm-greeter: greetd send failed: %s\n", strerror(__errno_location().*));
            return false;
        }
        off += @intCast(n);
    }
    return true;
}

fn greetd_read_all(buf: [*]u8, len: usize) bool {
    var off: usize = 0;
    while (off < len) {
        const n = recv(m.greetd_fd, @ptrCast(@alignCast(buf + off)), len - off, 0);
        if (n <= @as(isize, 0)) {
            _ = fprintf(stderr, "acwm-greeter: greetd closed: %s\n", if (n < @as(isize, 0)) strerror(__errno_location().*) else @constCast(@as([*c]const u8, "eof")));
            return false;
        }
        off += @intCast(n);
    }
    return true;
}

pub fn greetd_exchange(arg_req: [*c]const u8) callconv(.c) [*c]cJSON {
    const req = arg_req;
    // Take ownership of the caller's printed JSON (the cJSON_Print...
    // output, which for auth responses contains the password): free it on
    // every exit so the plaintext never lingers in the heap for the life
    // of the process.
    defer free(@ptrCast(@constCast(req)));
    if (req == null)
        return null;
    const len: usize = strlen(req);
    if (len > GREETD_MSG_MAX) {
        _ = fprintf(stderr, "acwm-greeter: greetd request too large\n");
        return null;
    }
    // greetd IPC framing: u32 length in native byte order, then JSON.
    var len32: u32 = @intCast(len);
    var hdr: [4]u8 = undefined;
    @memcpy(&hdr, std.mem.asBytes(&len32));
    if (!greetd_write_all(&hdr, hdr.len)) return null;
    if (!greetd_write_all(@ptrCast(req), len)) return null;

    var rhdr: [4]u8 = undefined;
    if (!greetd_read_all(&rhdr, rhdr.len)) return null;
    var rlen32: u32 = undefined;
    @memcpy(std.mem.asBytes(&rlen32), &rhdr);
    const rlen: usize = @intCast(rlen32);
    if (rlen > GREETD_MSG_MAX) {
        _ = fprintf(stderr, "acwm-greeter: greetd reply too large\n");
        return null;
    }
    const line: [*c]u8 = @ptrCast(@alignCast(malloc(rlen + 1)));
    if (line == null) return null;
    if (rlen > 0 and !greetd_read_all(line, rlen)) {
        free(@ptrCast(@alignCast(line)));
        return null;
    }
    line[rlen] = 0;
    var json: [*c]cJSON = cJSON_Parse(line);
    _ = &json;
    if (!(json != null)) {
        _ = fprintf(stderr, "acwm-greeter: invalid greetd reply: %s\n", line);
    }
    free(@ptrCast(@alignCast(line)));
    return json;
}

pub fn greetd_str(arg_obj: [*c]const cJSON, arg_key: [*c]const u8) callconv(.c) [*c]const u8 {
    var obj = arg_obj;
    _ = &obj;
    var key = arg_key;
    _ = &key;
    var v: [*c]cJSON = cJSON_GetObjectItemCaseSensitive(obj, key);
    _ = &v;
    return @ptrCast(@alignCast(if ((cJSON_IsString(v) != 0) and (v.*.valuestring != null)) @as(?*anyopaque, @ptrCast(@alignCast(v.*.valuestring))) else @as(?*anyopaque, null)));
}

pub fn greetd_bool(arg_obj: [*c]const cJSON, arg_key: [*c]const u8) callconv(.c) bool {
    var obj = arg_obj;
    _ = &obj;
    var key = arg_key;
    _ = &key;
    var v: [*c]cJSON = cJSON_GetObjectItemCaseSensitive(obj, key);
    _ = &v;
    return (cJSON_IsBool(v) != 0) and (cJSON_IsTrue(v) != 0);
}

/// Highest number of response-less auth_message round trips before the
/// greeter gives up (a buggy or hostile greeter could otherwise stream
/// them forever).
const GREETER_ACK_ROUNDS_MAX: c_int = 16;

/// Returned by the single-reply handler when greetd asked for an empty
/// post_auth_message_response and the driver must send one and continue.
const GREETER_ACK_PENDING: c_int = 2;

fn greetd_handle_auth_response_once(resp: [*c]cJSON) c_int {
    var @"type": [*c]const u8 = greetd_str(resp, "type");
    _ = &@"type";
    if (!(@"type" != null)) {
        _ = snprintf(@ptrCast(@alignCast(&m.message)), @sizeOf(@TypeOf(m.message)), "greetd: malformed reply");
        m.message_kind = AUTH_KIND_ERROR;
        return -@as(c_int, 1);
    }
    if (strcmp(@"type", "success") == @as(c_int, 0)) return 1;
    if (strcmp(@"type", "auth_message") == @as(c_int, 0)) {
        var msg: [*c]const u8 = greetd_str(resp, "auth_message");
        _ = &msg;
        var kind: [*c]const u8 = greetd_str(resp, "auth_message_type");
        _ = &kind;
        _ = snprintf(@ptrCast(@alignCast(&m.message)), @sizeOf(@TypeOf(m.message)), "%s", if (msg != null) msg else @as([*c]const u8, @ptrCast(@alignCast(@constCast("Authentication required")))));
        m.message_kind = AUTH_KIND_AUTH_MSG;
        const is_secret = (kind != null) and (strcmp(kind, "secret") == @as(c_int, 0));
        const is_visible = (kind != null) and (strcmp(kind, "visible") == @as(c_int, 0));
        if (is_secret or is_visible) {
            m.state = ST_PASSWORD;
            m.input_secret = is_secret;
            m.password_len = 0;
            m.password[@as(c_int, 0)] = '\x00';
            if (is_visible)
                m.message_kind = AUTH_KIND_INFO;
            return 0;
        }
        // info/error (or unknown) messages are not questions: acknowledge
        // with an empty response and keep reading the next greetd reply.
        if ((kind != null) and (strcmp(kind, "error") == @as(c_int, 0))) {
            m.message_kind = AUTH_KIND_ERROR;
        } else {
            m.message_kind = AUTH_KIND_INFO;
        }
        return GREETER_ACK_PENDING;
    }
    if (strcmp(@"type", "error") == @as(c_int, 0)) {
        var err_type: [*c]const u8 = greetd_str(resp, "error_type");
        _ = &err_type;
        var desc: [*c]const u8 = greetd_str(resp, "description");
        _ = &desc;
        _ = snprintf(@ptrCast(@alignCast(&m.message)), @sizeOf(@TypeOf(m.message)), "%s", if (desc != null) desc else @as([*c]const u8, @ptrCast(@alignCast(@constCast("authentication failed")))));
        m.message_kind = AUTH_KIND_ERROR;
        if ((err_type != null) and (strcmp(err_type, "auth_error") == @as(c_int, 0))) {
            m.state = ST_USERNAME;
            m.input_secret = true;
            m.password_len = 0;
            m.password[@as(c_int, 0)] = '\x00';
            return 0;
        }
        return -@as(c_int, 1);
    }
    _ = snprintf(@ptrCast(@alignCast(&m.message)), @sizeOf(@TypeOf(m.message)), "greetd: unknown reply '%s'", @"type");
    m.message_kind = AUTH_KIND_ERROR;
    return -@as(c_int, 1);
}

pub fn greetd_handle_auth_response(arg_resp: [*c]cJSON) callconv(.c) c_int {
    // The caller owns arg_resp (deleted after this returns); follow-up
    // replies exchanged inside the loop are owned here and freed before
    // every exit.
    const resp = arg_resp;
    var reply: [*c]cJSON = null;
    var rounds: c_int = 0;
    while (true) {
        const r = greetd_handle_auth_response_once(if (reply != null) reply else resp);
        if (r != GREETER_ACK_PENDING)
            return r;
        rounds += 1;
        if (rounds > GREETER_ACK_ROUNDS_MAX) {
            _ = snprintf(@ptrCast(@alignCast(&m.message)), @sizeOf(@TypeOf(m.message)), "greetd: too many response-less auth messages");
            m.message_kind = AUTH_KIND_ERROR;
            return -@as(c_int, 1);
        }
        var ack: [*c]cJSON = cJSON_CreateObject();
        _ = &ack;
        _ = cJSON_AddStringToObject(ack, "type", "post_auth_message_response");
        const next_reply: [*c]cJSON = greetd_exchange(cJSON_PrintUnformatted(ack));
        _ = &next_reply;
        cJSON_Delete(ack);
        if (reply != null)
            cJSON_Delete(reply);
        reply = next_reply;
        if (reply == null)
            return -@as(c_int, 1);
    }
}

pub fn greetd_start_session() callconv(.c) bool {
    var req: [*c]cJSON = cJSON_CreateObject();
    _ = &req;
    _ = cJSON_AddStringToObject(req, "type", "start_session");
    // greetd requires the command vector in start_session; the greeter
    // compositor does not read a user-session command from greetd's config.
    const cmd_env = getenv("ACWM_GREETER_COMMAND");
    const cmd_str: [*c]const u8 = if ((cmd_env != null) and (@as(c_int, cmd_env.*) != 0))
        @ptrCast(@alignCast(cmd_env))
    else
        @ptrCast(@alignCast(@as([*:0]const u8, "acwm")));
    var cmd: [*c]cJSON = cJSON_CreateArray();
    _ = &cmd;
    _ = cJSON_AddItemToArray(cmd, cJSON_CreateString(cmd_str));
    _ = cJSON_AddItemToObject(req, "cmd", cmd);
    var env: [*c]cJSON = cJSON_CreateArray();
    _ = &env;
    _ = cJSON_AddItemToArray(env, cJSON_CreateString("XDG_SESSION_TYPE=wayland"));
    _ = cJSON_AddItemToArray(env, cJSON_CreateString("XDG_CURRENT_DESKTOP=acwm"));
    _ = cJSON_AddItemToArray(env, cJSON_CreateString("XDG_SESSION_DESKTOP=acwm"));
    _ = cJSON_AddItemToObject(req, "env", env);
    var resp: [*c]cJSON = greetd_exchange(cJSON_PrintUnformatted(req));
    _ = &resp;
    cJSON_Delete(req);
    if (!(resp != null)) return false;
    var @"type": [*c]const u8 = greetd_str(resp, "type");
    _ = &@"type";
    var ok: bool = (@"type" != null) and (strcmp(@"type", "success") == @as(c_int, 0));
    _ = &ok;
    if (!ok) {
        var desc: [*c]const u8 = greetd_str(resp, "description");
        _ = &desc;
        _ = snprintf(@ptrCast(@alignCast(&m.message)), @sizeOf(@TypeOf(m.message)), "%s", if (desc != null) desc else @as([*c]const u8, @ptrCast(@alignCast(@constCast("failed to start session")))));
        m.message_kind = AUTH_KIND_ERROR;
    }
    cJSON_Delete(resp);
    return ok;
}

pub fn greetd_authenticate() callconv(.c) void {
    var req: [*c]cJSON = cJSON_CreateObject();
    _ = &req;
    _ = cJSON_AddStringToObject(req, "type", "create_session");
    _ = cJSON_AddStringToObject(req, "username", @ptrCast(@alignCast(&m.username)));
    var resp: [*c]cJSON = greetd_exchange(cJSON_PrintUnformatted(req));
    _ = &resp;
    cJSON_Delete(req);
    if (!(resp != null)) {
        _ = snprintf(@ptrCast(@alignCast(&m.message)), @sizeOf(@TypeOf(m.message)), "greetd unreachable");
        m.message_kind = AUTH_KIND_ERROR;
        m.state = ST_USERNAME;
        greeter_refresh();
        return;
    }
    var r: c_int = greetd_handle_auth_response(resp);
    _ = &r;
    cJSON_Delete(resp);
    if (r == @as(c_int, 1)) {
        if (greetd_start_session()) {
            greeter_quit_compositor();
            m.running = false;
            return;
        }
        m.state = ST_USERNAME;
        greeter_refresh();
        return;
    }
    if (r < @as(c_int, 0)) {
        m.state = ST_USERNAME;
    }
    greeter_refresh();
}

pub fn greetd_post_response(arg_response: [*c]const u8) callconv(.c) void {
    var response = arg_response;
    _ = &response;
    var req: [*c]cJSON = cJSON_CreateObject();
    _ = &req;
    _ = cJSON_AddStringToObject(req, "type", "post_auth_message_response");
    _ = cJSON_AddStringToObject(req, "response", response);
    var resp: [*c]cJSON = greetd_exchange(cJSON_PrintUnformatted(req));
    _ = &resp;
    cJSON_Delete(req);
    if (!(resp != null)) {
        _ = snprintf(@ptrCast(@alignCast(&m.message)), @sizeOf(@TypeOf(m.message)), "greetd unreachable");
        m.message_kind = AUTH_KIND_ERROR;
        m.state = ST_USERNAME;
        greeter_refresh();
        return;
    }
    var r: c_int = greetd_handle_auth_response(resp);
    _ = &r;
    cJSON_Delete(resp);
    if (r == @as(c_int, 1)) {
        if (greetd_start_session()) {
            greeter_quit_compositor();
            m.running = false;
            return;
        }
        m.state = ST_USERNAME;
        greeter_refresh();
        return;
    }
    if (r < @as(c_int, 0)) {
        m.state = ST_USERNAME;
    }
    greeter_refresh();
}

/// greetd starts the user session only after the greeter compositor
/// process exits. The greeter is a client of the greeter acwm instance, so
/// ask that compositor to quit over its IPC socket once authentication
/// succeeds.
fn greeter_quit_compositor() void {
    const raw = getenv("ACWM_INSTANCE_SIGNATURE");
    if ((raw == null) or (@as(c_int, raw.*) == 0)) return;
    const path: [*c]const u8 = @ptrCast(@alignCast(raw));
    var addr: struct_sockaddr_un = undefined;
    if (strlen(path) >= @sizeOf(@TypeOf(addr.sun_path))) return;
    const sfd = socket(PF_LOCAL, SOCK_STREAM | SOCK_CLOEXEC, 0);
    if (sfd < @as(c_int, 0)) return;
    defer _ = close(sfd);
    _ = memset(@ptrCast(@alignCast(&addr)), 0, @sizeOf(@TypeOf(addr)));
    addr.sun_family = PF_LOCAL;
    _ = memcpy(@ptrCast(@alignCast(&addr.sun_path)), path, strlen(path) + 1);
    if (connect(sfd, __CONST_SOCKADDR_ARG{
        .__sockaddr__ = @ptrCast(@alignCast(&addr)),
    }, @truncate(@sizeOf(@TypeOf(addr)))) < @as(c_int, 0)) return;
    const cmd = "dispatch quit\n";
    _ = send(sfd, @ptrCast(@alignCast(cmd.ptr)), cmd.len, MSG_NOSIGNAL);
}

pub fn greetd_connect() callconv(.c) bool {
    var sock: [*c]const u8 = getenv("GREETD_SOCK");
    _ = &sock;
    if (!(sock != null) or !(@as(c_int, sock.*) != 0)) {
        _ = fprintf(stderr, "acwm-greeter: GREETD_SOCK is not set. Start this client from a greetd greeter session.\n");
        return false;
    }
    var fd: c_int = socket(PF_LOCAL, SOCK_STREAM | SOCK_CLOEXEC, 0);
    _ = &fd;
    if (fd < @as(c_int, 0)) return false;
    var addr: struct_sockaddr_un = undefined;
    _ = &addr;
    _ = memset(@ptrCast(@alignCast(&addr)), 0, @sizeOf(@TypeOf(addr)));
    addr.sun_family = PF_LOCAL;
    // The path has to be copied into sun_path: connecting to the all-zero
    // (empty abstract) address always fails, which left the greeter
    // unable to reach greetd at all.
    if (strlen(sock) >= @sizeOf(@TypeOf(addr.sun_path))) {
        _ = fprintf(stderr, "acwm-greeter: greetd socket path is too long\n");
        _ = close(fd);
        return false;
    }
    _ = memcpy(@ptrCast(@alignCast(&addr.sun_path)), sock, strlen(sock) + 1);
    if (connect(fd, __CONST_SOCKADDR_ARG{
        .__sockaddr__ = @ptrCast(@alignCast(&addr)),
    }, @truncate(@sizeOf(@TypeOf(addr)))) < @as(c_int, 0)) {
        _ = fprintf(stderr, "acwm-greeter: cannot connect to greetd: %s\n", strerror(__errno_location().*));
        _ = close(fd);
        return false;
    }
    m.greetd_fd = fd;
    return true;
}

pub fn greetd_cancel() callconv(.c) void {
    var req: [*c]cJSON = cJSON_CreateObject();
    _ = &req;
    _ = cJSON_AddStringToObject(req, "type", "cancel_session");
    var resp: [*c]cJSON = greetd_exchange(cJSON_PrintUnformatted(req));
    _ = &resp;
    cJSON_Delete(resp);
}

pub fn greeter_render() callconv(.c) void {
    if ((!m.configured or !(m.width != 0)) or !(m.height != 0)) return;
    var buffer: [*c]struct_greeter_buffer = greeter_buffer_create(@bitCast(@as(c_uint, @truncate(m.width))), @bitCast(@as(c_uint, @truncate(m.height))));
    _ = &buffer;
    if (!(buffer != null)) return;
    var surface: ?*cairo_surface_t = cairo_image_surface_create_for_data(@ptrCast(@alignCast(buffer.*.data)), CAIRO_FORMAT_ARGB32, @bitCast(@as(c_uint, @truncate(m.width))), @bitCast(@as(c_uint, @truncate(m.height))), @as(c_int, @bitCast(@as(c_uint, @truncate(m.width)))) * @as(c_int, 4));
    _ = &surface;
    var cr: ?*cairo_t = cairo_create(surface);
    _ = &cr;
    var r: f64 = undefined;
    _ = &r;
    var g: f64 = undefined;
    _ = &g;
    var b: f64 = undefined;
    _ = &b;
    var a: f64 = undefined;
    _ = &a;
    cairo_set_operator(cr, CAIRO_OPERATOR_OVER);
    rgba_to_cairo(GREETER_COL_BACKDROP, &r, &g, &b, &a);
    cairo_set_source_rgba(cr, r, g, b, a);
    cairo_rectangle(cr, @floatFromInt(@as(c_int, 0)), @floatFromInt(@as(c_int, 0)), @floatFromInt(m.width), @floatFromInt(m.height));
    cairo_fill(cr);
    var panel_h: u32 = @bitCast(@as(c_int, ((GREETER_PAD + GREETER_INPUT_H) + (GREETER_ROW_H * @as(c_int, 2))) + GREETER_PAD));
    _ = &panel_h;
    var panel_w: u32 = GREETER_PANEL_W;
    _ = &panel_w;
    var panel_x: u32 = (m.width -% panel_w) / @as(u32, 2);
    _ = &panel_x;
    var panel_y: u32 = (m.height -% panel_h) / @as(u32, 2);
    _ = &panel_y;
    rgba_to_cairo(GREETER_COL_PANEL, &r, &g, &b, &a);
    cairo_set_source_rgba(cr, r, g, b, a);
    cairo_rectangle(cr, @floatFromInt(panel_x), @floatFromInt(panel_y), @floatFromInt(panel_w), @floatFromInt(panel_h));
    cairo_fill(cr);
    rgba_to_cairo(GREETER_COL_BORDER, &r, &g, &b, &a);
    cairo_set_source_rgba(cr, r, g, b, a);
    cairo_rectangle(cr, @floatFromInt(panel_x), @floatFromInt(panel_y), @floatFromInt(panel_w), @floatFromInt(panel_h));
    cairo_set_line_width(cr, 1.0);
    cairo_stroke(cr);
    var tx: f64 = @floatFromInt(panel_x +% @as(u32, GREETER_PAD));
    _ = &tx;
    var ty: f64 = @floatFromInt(panel_y +% @as(u32, GREETER_PAD));
    _ = &ty;
    greeter_draw_text(cr, "acwm", tx, ty, GREETER_COL_ACCENT);
    var prompt: [*c]const u8 = if (m.state == @as(enum_greeter_ui_state, ST_PASSWORD))
        (if (m.input_secret) @constCast("Password:") else @constCast("Response:"))
    else
        @constCast("Username:");
    _ = &prompt;
    var pw: f64 = @floatFromInt(greeter_text_width(cr, prompt));
    _ = &pw;
    var in_x: f64 = (tx + pw) + @as(f64, @floatFromInt(@as(c_int, 14)));
    _ = &in_x;
    var in_y: f64 = ty + @as(f64, @floatFromInt(GREETER_ROW_H));
    _ = &in_y;
    rgba_to_cairo(GREETER_COL_BORDER, &r, &g, &b, &a);
    cairo_set_source_rgba(cr, r, g, b, a);
    cairo_rectangle(cr, tx, ty + @as(f64, @floatFromInt(GREETER_ROW_H)), @floatFromInt(panel_w -% @as(u32, @bitCast(@as(c_int, @as(c_int, 2) * GREETER_PAD)))), @floatFromInt(GREETER_INPUT_H));
    cairo_fill(cr);
    greeter_draw_text(cr, prompt, tx, in_y + (@as(f64, @floatFromInt(GREETER_INPUT_H - @as(c_int, 16))) / @as(f64, 2.0)), GREETER_COL_DIM);
    var shown: [256]u8 = undefined;
    _ = &shown;
    if ((m.state == @as(enum_greeter_ui_state, ST_PASSWORD)) and m.input_secret) {
        var shown_len: usize = 0;
        _ = &shown_len;
        {
            var i: usize = 0;
            _ = &i;
            while ((i < m.password_len) and ((shown_len +% @as(usize, 2)) < @sizeOf(@TypeOf(shown)))) : (i +%= 1) {
                shown[
                    blk: {
                        const ref = &shown_len;
                        const tmp = ref.*;
                        ref.* +%= 1;
                        break :blk tmp;
                    }
                ] = '*';
            }
        }
        shown[shown_len] = '\x00';
    } else if (m.state == @as(enum_greeter_ui_state, ST_PASSWORD)) {
        _ = snprintf(@ptrCast(@alignCast(&shown)), @sizeOf(@TypeOf(shown)), "%s", @as([*c]u8, @ptrCast(@alignCast(&m.password))));
    } else {
        _ = snprintf(@ptrCast(@alignCast(&shown)), @sizeOf(@TypeOf(shown)), "%s", @as([*c]u8, @ptrCast(@alignCast(&m.username))));
    }
    var display_text: [*c]u8 = @ptrCast(@alignCast(&shown));
    _ = &display_text;
    if (!(@as(c_int, display_text.*) != 0)) {
        display_text = if (m.state == @as(enum_greeter_ui_state, ST_PASSWORD)) @constCast("") else @constCast("type your username…");
    }
    greeter_draw_text(cr, display_text, in_x, in_y + (@as(f64, @floatFromInt(GREETER_INPUT_H - @as(c_int, 16))) / @as(f64, 2.0)), GREETER_COL_TEXT);
    var text_w: f64 = @floatFromInt(greeter_text_width(cr, display_text));
    _ = &text_w;
    if (strcmp(display_text, "type your username…") != @as(c_int, 0)) {
        rgba_to_cairo(GREETER_COL_ACCENT, &r, &g, &b, &a);
        cairo_set_source_rgba(cr, r, g, b, a);
        cairo_rectangle(cr, (in_x + text_w) + @as(f64, 2.0), in_y + (@as(f64, @floatFromInt(GREETER_INPUT_H - @as(c_int, 16))) / @as(f64, 2.0)), 2.0, @floatFromInt(@as(c_int, 16)));
        cairo_fill(cr);
    }
    var msg: [*c]const u8 = if (m.message[@as(c_int, 0)] != 0) @as([*c]u8, @ptrCast(@alignCast(&m.message))) else @constCast("");
    _ = &msg;
    if (@as(c_int, msg[@as(c_int, 0)]) != 0) {
        var color: u32 = GREETER_COL_DIM;
        _ = &color;
        if (m.message_kind == @as(enum_greeter_auth_kind, AUTH_KIND_ERROR)) {
            color = GREETER_COL_ERROR;
        } else if (m.message_kind == @as(enum_greeter_auth_kind, AUTH_KIND_AUTH_MSG)) {
            color = GREETER_COL_TEXT;
        }
        greeter_draw_text(cr, msg, tx, @floatFromInt((((panel_y +% @as(u32, GREETER_PAD)) +% @as(u32, GREETER_INPUT_H)) +% @as(u32, GREETER_ROW_H)) +% @as(u32, 8)), color);
    } else if (m.state == @as(enum_greeter_ui_state, ST_WAIT)) {
        greeter_draw_text(cr, "Authenticating…", tx, @floatFromInt((((panel_y +% @as(u32, GREETER_PAD)) +% @as(u32, GREETER_INPUT_H)) +% @as(u32, GREETER_ROW_H)) +% @as(u32, 8)), GREETER_COL_DIM);
    }
    greeter_draw_text(cr, "Enter continue   Esc cancel   Ctrl+U clear", tx, @floatFromInt((panel_y +% panel_h) -% @as(u32, 24)), GREETER_COL_DIM);
    cairo_destroy(cr);
    cairo_surface_flush(surface);
    wl_surface_set_buffer_scale(m.surface, m.scale);
    wl_surface_attach(m.surface, buffer.*.wl_buffer, 0, 0);
    wl_surface_damage_buffer(m.surface, 0, 0, @bitCast(@as(c_uint, @truncate(m.width *% @as(u32, @bitCast(@as(c_int, m.scale)))))), @bitCast(@as(c_uint, @truncate(m.height *% @as(u32, @bitCast(@as(c_int, m.scale)))))));
    wl_surface_commit(m.surface);
    cairo_surface_destroy(surface);
}

pub fn greeter_refresh() callconv(.c) void {
    greeter_render();
}

pub fn greeter_input_append(arg_buf: [*c]u8, arg_len: [*c]usize, arg_max: usize, arg_text: [*c]const u8, arg_n: usize) callconv(.c) void {
    var buf = arg_buf;
    _ = &buf;
    var len = arg_len;
    _ = &len;
    var max = arg_max;
    _ = &max;
    var text = arg_text;
    _ = &text;
    var n = arg_n;
    _ = &n;
    if ((len.* +% n) >= max) return;
    _ = memcpy(@ptrCast(@alignCast(buf + len.*)), @ptrCast(@alignCast(text)), n);
    len.* +%= n;
    buf[len.*] = '\x00';
}

pub fn greeter_input_backspace(arg_buf: [*c]u8, arg_len: [*c]usize) callconv(.c) void {
    var buf = arg_buf;
    _ = &buf;
    var len = arg_len;
    _ = &len;
    if (len.* == @as(usize, 0)) return;
    while ((len.* > @as(usize, 0)) and ((@as(c_int, buf[
        blk: {
            const ref = &len.*;
            ref.* -%= 1;
            break :blk ref.*;
        }
    ]) & @as(c_int, 192)) == @as(c_int, 128))) {}
    buf[len.*] = '\x00';
}

pub fn greeter_submit() callconv(.c) void {
    if (m.state == @as(enum_greeter_ui_state, ST_USERNAME)) {
        if (m.username_len == @as(usize, 0)) return;
        m.state = ST_WAIT;
        m.message[@as(c_int, 0)] = '\x00';
        greeter_refresh();
        greetd_authenticate();
    } else if (m.state == @as(enum_greeter_ui_state, ST_PASSWORD)) {
        m.state = ST_WAIT;
        m.message[@as(c_int, 0)] = '\x00';
        greeter_refresh();
        greetd_post_response(@ptrCast(@alignCast(&m.password)));
        _ = memset(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&m.password))))), 0, @sizeOf(@TypeOf(m.password)));
        m.password_len = 0;
    }
}

pub fn greeter_cancel_auth() callconv(.c) void {
    if (m.state != @as(enum_greeter_ui_state, ST_USERNAME)) {
        greetd_cancel();
        m.state = ST_USERNAME;
        m.input_secret = true;
        m.password_len = 0;
        m.password[@as(c_int, 0)] = '\x00';
        m.message[@as(c_int, 0)] = '\x00';
    }
    greeter_refresh();
}

pub fn greeter_mod_active(arg_name: [*c]const u8) callconv(.c) bool {
    var name = arg_name;
    _ = &name;
    if (!(m.xkb_state != null)) return false;
    return xkb_state_mod_name_is_active(m.xkb_state, name, XKB_STATE_MODS_EFFECTIVE) > @as(c_int, 0);
}

pub fn greeter_handle_key(arg_sym: xkb_keysym_t) callconv(.c) void {
    var sym = arg_sym;
    _ = &sym;
    if ((sym == @as(xkb_keysym_t, XKB_KEY_Return)) or (sym == @as(xkb_keysym_t, XKB_KEY_KP_Enter))) {
        if (m.state != @as(enum_greeter_ui_state, ST_WAIT)) {
            greeter_submit();
        }
        return;
    }
    if (sym == @as(xkb_keysym_t, XKB_KEY_Escape)) {
        greeter_cancel_auth();
        return;
    }
    if (sym == @as(xkb_keysym_t, XKB_KEY_BackSpace)) {
        var buf: [*c]u8 = if (m.state == @as(enum_greeter_ui_state, ST_PASSWORD)) @as([*c]u8, @ptrCast(@alignCast(&m.password))) else @as([*c]u8, @ptrCast(@alignCast(&m.username)));
        _ = &buf;
        var len: [*c]usize = if (m.state == @as(enum_greeter_ui_state, ST_PASSWORD)) &m.password_len else &m.username_len;
        _ = &len;
        greeter_input_backspace(buf, len);
        greeter_refresh();
        return;
    }
    if (greeter_mod_active("Control")) {
        if (sym == @as(xkb_keysym_t, XKB_KEY_u)) {
            var buf: [*c]u8 = if (m.state == @as(enum_greeter_ui_state, ST_PASSWORD)) @as([*c]u8, @ptrCast(@alignCast(&m.password))) else @as([*c]u8, @ptrCast(@alignCast(&m.username)));
            _ = &buf;
            var len: [*c]usize = if (m.state == @as(enum_greeter_ui_state, ST_PASSWORD)) &m.password_len else &m.username_len;
            _ = &len;
            len.* = 0;
            buf[@as(c_int, 0)] = '\x00';
            greeter_refresh();
        }
        return;
    }
    if (m.state == @as(enum_greeter_ui_state, ST_WAIT)) return;
    var buffer: [8]u8 = [1]u8{
        0,
    } ++ @as([7]u8, @splat(0));
    _ = &buffer;
    var n: c_int = xkb_keysym_to_utf8(sym, @ptrCast(@alignCast(&buffer)), @sizeOf(@TypeOf(buffer)));
    _ = &n;
    if (n > @as(c_int, 0)) {
        if (m.state == @as(enum_greeter_ui_state, ST_PASSWORD)) {
            greeter_input_append(@ptrCast(@alignCast(&m.password)), &m.password_len, @sizeOf(@TypeOf(m.password)), @ptrCast(@alignCast(&buffer)), @as(usize, @bitCast(@as(c_long, n))) -% @as(usize, 1));
        } else {
            greeter_input_append(@ptrCast(@alignCast(&m.username)), &m.username_len, @sizeOf(@TypeOf(m.username)), @ptrCast(@alignCast(&buffer)), @as(usize, @bitCast(@as(c_long, n))) -% @as(usize, 1));
        }
        greeter_refresh();
    }
}

pub fn greeter_keyboard_keymap(arg_data: ?*anyopaque, arg_keyboard: ?*struct_wl_keyboard, arg_format: u32, arg_fd: i32, arg_size: u32) callconv(.c) void {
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

pub fn greeter_keyboard_enter(arg_data: ?*anyopaque, arg_keyboard: ?*struct_wl_keyboard, arg_serial: u32, arg_surface: ?*struct_wl_surface, arg_keys: [*c]struct_wl_array) callconv(.c) void {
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

pub fn greeter_keyboard_leave(arg_data: ?*anyopaque, arg_keyboard: ?*struct_wl_keyboard, arg_serial: u32, arg_surface: ?*struct_wl_surface) callconv(.c) void {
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

pub fn greeter_keyboard_key(arg_data: ?*anyopaque, arg_keyboard: ?*struct_wl_keyboard, arg_serial: u32, arg_time_1: u32, arg_key: u32, arg_state: u32) callconv(.c) void {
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
    if (state != @as(u32, WL_KEYBOARD_KEY_STATE_PRESSED)) return;
    var sym: xkb_keysym_t = xkb_state_key_get_one_sym(m.xkb_state, key +% @as(u32, 8));
    _ = &sym;
    if (sym == @as(xkb_keysym_t, XKB_KEY_NoSymbol)) return;
    greeter_handle_key(sym);
}

pub fn greeter_keyboard_modifiers(arg_data: ?*anyopaque, arg_keyboard: ?*struct_wl_keyboard, arg_serial: u32, arg_mods_depressed: u32, arg_mods_latched: u32, arg_mods_locked: u32, arg_group: u32) callconv(.c) void {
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

pub fn greeter_keyboard_repeat_info(arg_data: ?*anyopaque, arg_keyboard: ?*struct_wl_keyboard, arg_rate: i32, arg_delay: i32) callconv(.c) void {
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

pub fn seat_handle_capabilities(arg_data: ?*anyopaque, arg_seat: ?*struct_wl_seat, arg_capabilities: u32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var seat = arg_seat;
    _ = &seat;
    var capabilities = arg_capabilities;
    _ = &capabilities;
    _ = &data;
    if (((capabilities & @as(u32, WL_SEAT_CAPABILITY_KEYBOARD)) != 0) and (@as(u32, @bitCast(@as(c_int, @intFromBool(!(m.keyboard != null))))) != 0)) {
        m.keyboard = wl_seat_get_keyboard(seat);
        _ = wl_keyboard_add_listener(m.keyboard, &keyboard_listener, null);
    }
}

pub fn seat_handle_name(arg_data: ?*anyopaque, arg_seat: ?*struct_wl_seat, arg_name: [*c]const u8) callconv(.c) void {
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

pub fn output_handle_geometry(arg_data: ?*anyopaque, arg_wl_output_1: ?*struct_wl_output, arg_x: i32, arg_y: i32, arg_pw: i32, arg_ph: i32, arg_subpixel: i32, arg_make: [*c]const u8, arg_model: [*c]const u8, arg_transform: i32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    var pw = arg_pw;
    _ = &pw;
    var ph = arg_ph;
    _ = &ph;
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
    _ = &pw;
    _ = &ph;
    _ = &subpixel;
    _ = &make;
    _ = &model;
    _ = &transform;
}

pub fn output_handle_mode(arg_data: ?*anyopaque, arg_wl_output_1: ?*struct_wl_output, arg_flags: u32, arg_width: i32, arg_height: i32, arg_refresh: i32) callconv(.c) void {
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

pub fn output_handle_scale(arg_data: ?*anyopaque, arg_wl_output_1: ?*struct_wl_output, arg_factor: i32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
    var factor = arg_factor;
    _ = &factor;
    var o: [*c]struct_greeter_output = @ptrCast(@alignCast(data));
    _ = &o;
    if (factor > m.scale) {
        m.scale = if (factor > @as(c_int, 1)) factor else @as(c_int, 1);
        greeter_refresh();
    }
    _ = &o;
}

pub fn output_handle_done(arg_data: ?*anyopaque, arg_wl_output_1: ?*struct_wl_output) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
    _ = &data;
    _ = &wl_output_1;
}

pub fn output_handle_name(arg_data: ?*anyopaque, arg_wl_output_1: ?*struct_wl_output, arg_name: [*c]const u8) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
    var name = arg_name;
    _ = &name;
    _ = &data;
    _ = &wl_output_1;
    _ = &name;
}

pub fn output_handle_description(arg_data: ?*anyopaque, arg_wl_output_1: ?*struct_wl_output, arg_description: [*c]const u8) callconv(.c) void {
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

pub fn layer_surface_configure(arg_data: ?*anyopaque, arg_ls: ?*struct_zwlr_layer_surface_v1, arg_serial: u32, arg_width: u32, arg_height: u32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var ls = arg_ls;
    _ = &ls;
    var serial = arg_serial;
    _ = &serial;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = &data;
    zwlr_layer_surface_v1_ack_configure(ls, serial);
    if (width > @as(u32, 0)) {
        m.width = width;
    }
    if (height > @as(u32, 0)) {
        m.height = height;
    }
    m.configured = true;
    greeter_render();
}

pub fn layer_surface_closed(arg_data: ?*anyopaque, arg_ls: ?*struct_zwlr_layer_surface_v1) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var ls = arg_ls;
    _ = &ls;
    _ = &data;
    _ = &ls;
    m.running = false;
}

pub fn registry_handle_global(arg_data: ?*anyopaque, arg_reg: ?*struct_wl_registry, arg_name: u32, arg_interface: [*c]const u8, arg_version: u32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var reg = arg_reg;
    _ = &reg;
    var name = arg_name;
    _ = &name;
    var interface = arg_interface;
    _ = &interface;
    var version = arg_version;
    _ = &version;
    if (strcmp(interface, wl_compositor_interface.name) == @as(c_int, 0)) {
        m.compositor = @ptrCast(@alignCast(wl_registry_bind(reg, name, &wl_compositor_interface, if (version < @as(u32, 5)) version else @as(u32, 5))));
    } else if (strcmp(interface, wl_shm_interface.name) == @as(c_int, 0)) {
        m.shm = @ptrCast(@alignCast(wl_registry_bind(reg, name, &wl_shm_interface, 1)));
    } else if (strcmp(interface, zwlr_layer_shell_v1_interface.name) == @as(c_int, 0)) {
        m.layer_shell = @ptrCast(@alignCast(wl_registry_bind(reg, name, &zwlr_layer_shell_v1_interface, if (version < @as(u32, 4)) version else @as(u32, 4))));
    } else if (strcmp(interface, wl_seat_interface.name) == @as(c_int, 0)) {
        m.seat = @ptrCast(@alignCast(wl_registry_bind(reg, name, &wl_seat_interface, if (version < @as(u32, 7)) version else @as(u32, 7))));
        if (m.seat != null)
            _ = wl_seat_add_listener(m.seat, &seat_listener, null);
    } else if (strcmp(interface, wl_output_interface.name) == @as(c_int, 0)) {
        var o: [*c]struct_greeter_output = undefined;
        o = @ptrCast(@alignCast(calloc(1, @sizeOf(@TypeOf(o.*)))));
        _ = &o;
        if (!(o != null)) return;
        o.*.global_name = name;
        o.*.wl_output = @ptrCast(@alignCast(wl_registry_bind(reg, name, &wl_output_interface, if (version < @as(u32, 2)) version else @as(u32, 2))));
        // wl_proxy_add_listener aborts on a null proxy (OOM-only).
        if (o.*.wl_output != null)
            _ = wl_output_add_listener(o.*.wl_output, &output_listener, @ptrCast(@alignCast(o)));
        wl_list_insert(&m.outputs, &o.*.link);
    }
}

pub fn registry_handle_global_remove(arg_data: ?*anyopaque, arg_reg: ?*struct_wl_registry, arg_name: u32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var reg = arg_reg;
    _ = &reg;
    var name = arg_name;
    _ = &name;
    _ = &data;
    _ = &reg;
    _ = &name;
}

pub fn greeter_signal(arg_signal_number: c_int) callconv(.c) void {
    var signal_number = arg_signal_number;
    _ = &signal_number;
    _ = &signal_number;
    m.running = false;
}

pub fn usage() callconv(.c) c_int {
    _ = printf("acwm-greeter — greetd greeter client for acwm\n\n  Runs inside the acwm greeter session and provides the\n  username/password UI over greetd. Requires GREETD_SOCK.\n\n  Environment:\n    GREETD_SOCK            greetd IPC socket (required)\n    ACWM_GREETER_FONT      pango font (default \"sans 11\")\n    ACWM_GREETER_COMMAND   session command sent to greetd (default \"acwm\")\n    ACWM_INSTANCE_SIGNATURE greeter compositor IPC socket (set by acwm)\n");
    return 0;
}

const testing = std.testing;

extern "c" fn socketpair(domain: c_int, typ: c_int, protocol: c_int, sv: *[2]c_int) c_int;

fn testDupZ(s: []const u8) [*c]u8 {
    const p: [*c]u8 = @ptrCast(@alignCast(malloc(s.len + 1)));
    if (p == null) return null;
    @memcpy(p[0..s.len], s);
    p[s.len] = 0;
    return p;
}

fn testRecvExact(fd: c_int, buf: [*]u8, len: usize) bool {
    var off: usize = 0;
    while (off < len) {
        const n = recv(fd, @ptrCast(@alignCast(buf + off)), len - off, 0);
        if (n <= @as(isize, 0)) return false;
        off += @intCast(n);
    }
    return true;
}

fn testSendFrame(fd: c_int, json: []const u8) bool {
    var frame: [4096]u8 = undefined;
    if (json.len + 4 > frame.len) return false;
    var len32: u32 = @intCast(json.len);
    @memcpy(frame[0..4], std.mem.asBytes(&len32));
    @memcpy(frame[4 .. 4 + json.len], json);
    var off: usize = 0;
    const total = 4 + json.len;
    while (off < total) {
        const n = send(fd, @ptrCast(@alignCast(&frame[off])), total - off, 0);
        if (n <= @as(isize, 0)) return false;
        off += @intCast(n);
    }
    return true;
}

fn testRecvFrame(fd: c_int, out: []u8) ?[]const u8 {
    var hdr: [4]u8 = undefined;
    if (!testRecvExact(fd, &hdr, hdr.len)) return null;
    var len32: u32 = undefined;
    @memcpy(std.mem.asBytes(&len32), &hdr);
    const len: usize = @intCast(len32);
    if (len > out.len) return null;
    if (len > 0 and !testRecvExact(fd, out.ptr, len)) return null;
    return out[0..len];
}

fn testParse(s: [*:0]const u8) [*c]cJSON {
    return cJSON_Parse(@ptrCast(@alignCast(s)));
}

test "greetd_exchange uses native-endian length framing and parses reply" {
    var sv: [2]c_int = undefined;
    try testing.expectEqual(@as(c_int, 0), socketpair(PF_LOCAL, SOCK_STREAM, 0, &sv));
    defer _ = close(sv[0]);
    defer _ = close(sv[1]);
    try testing.expect(testSendFrame(sv[1], "{\"type\":\"success\"}"));

    m.greetd_fd = sv[0];
    defer m.greetd_fd = -1;
    const resp = greetd_exchange(testDupZ("{\"type\":\"cancel_session\"}"));
    try testing.expect(resp != null);
    defer cJSON_Delete(resp);
    const typ = greetd_str(resp, "type");
    try testing.expect(typ != null);
    try testing.expectEqual(@as(c_int, 0), strcmp(typ, "success"));

    var got_buf: [256]u8 = undefined;
    const got = testRecvFrame(sv[1], got_buf[0..]) orelse {
        try testing.expect(false);
        return error.TestUnexpectedResult;
    };
    try testing.expectEqualStrings("{\"type\":\"cancel_session\"}", got);
}

test "greetd_start_session sends cmd and env" {
    var sv: [2]c_int = undefined;
    try testing.expectEqual(@as(c_int, 0), socketpair(PF_LOCAL, SOCK_STREAM, 0, &sv));
    defer _ = close(sv[0]);
    defer _ = close(sv[1]);
    try testing.expect(testSendFrame(sv[1], "{\"type\":\"success\"}"));

    m.greetd_fd = sv[0];
    defer m.greetd_fd = -1;
    try testing.expect(greetd_start_session());

    var got_buf: [2048]u8 = undefined;
    const got = testRecvFrame(sv[1], got_buf[0..]) orelse {
        try testing.expect(false);
        return error.TestUnexpectedResult;
    };
    got_buf[got.len] = 0;
    const obj = cJSON_Parse(@ptrCast(&got_buf));
    try testing.expect(obj != null);
    defer cJSON_Delete(obj);

    const cmd = cJSON_GetObjectItemCaseSensitive(obj, "cmd");
    try testing.expect(cmd != null);
    try testing.expectEqual(@as(c_int, 1), cJSON_GetArraySize(cmd));
    const first = cJSON_GetArrayItem(cmd, 0);
    try testing.expect(first != null);
    try testing.expect(cJSON_IsString(first) != 0);
    try testing.expectEqualStrings("acwm", std.mem.span(@as([*:0]const u8, @ptrCast(first.*.valuestring))));

    const env = cJSON_GetObjectItemCaseSensitive(obj, "env");
    try testing.expect(env != null);
    try testing.expect(cJSON_GetArraySize(env) >= 1);
}

test "greetd auth messages prompt for secret and visible input instead of auto-acknowledging" {
    m.state = ST_WAIT;
    m.input_secret = true;
    m.message[0] = 0;

    const secret = testParse("{\"type\":\"auth_message\",\"auth_message_type\":\"secret\",\"auth_message\":\"Password: \"}");
    try testing.expect(secret != null);
    defer cJSON_Delete(secret);
    try testing.expectEqual(@as(c_int, 0), greetd_handle_auth_response_once(secret));
    try testing.expectEqual(@as(enum_greeter_ui_state, @intCast(ST_PASSWORD)), m.state);
    try testing.expect(m.input_secret);
    try testing.expectEqualStrings("Password: ", std.mem.span(@as([*:0]const u8, @ptrCast(&m.message))));

    m.state = ST_WAIT;
    m.input_secret = true;
    const visible = testParse("{\"type\":\"auth_message\",\"auth_message_type\":\"visible\",\"auth_message\":\"OTP: \"}");
    try testing.expect(visible != null);
    defer cJSON_Delete(visible);
    try testing.expectEqual(@as(c_int, 0), greetd_handle_auth_response_once(visible));
    try testing.expectEqual(@as(enum_greeter_ui_state, @intCast(ST_PASSWORD)), m.state);
    try testing.expect(!m.input_secret);

    const info = testParse("{\"type\":\"auth_message\",\"auth_message_type\":\"info\",\"auth_message\":\"hello\"}");
    try testing.expect(info != null);
    defer cJSON_Delete(info);
    try testing.expectEqual(GREETER_ACK_PENDING, greetd_handle_auth_response_once(info));

    const success = testParse("{\"type\":\"success\"}");
    try testing.expect(success != null);
    defer cJSON_Delete(success);
    try testing.expectEqual(@as(c_int, 1), greetd_handle_auth_response_once(success));

    const err = testParse("{\"type\":\"error\",\"error_type\":\"auth_error\",\"description\":\"bad password\"}");
    try testing.expect(err != null);
    defer cJSON_Delete(err);
    _ = memset(&m.username, 0, @sizeOf(@TypeOf(m.username)));
    _ = memcpy(&m.username, "alice", 5);
    m.username_len = 5;
    try testing.expectEqual(@as(c_int, 0), greetd_handle_auth_response_once(err));
    try testing.expectEqual(@as(enum_greeter_ui_state, @intCast(ST_USERNAME)), m.state);
    try testing.expectEqualStrings("alice", std.mem.sliceTo(&m.username, 0));
}

pub fn client_main(arg_argc: c_int, arg_argv: [*c][*c]u8) c_int {
    var argc = arg_argc;
    _ = &argc;
    var argv = arg_argv;
    _ = &argv;
    if ((argc > @as(c_int, 1)) and ((strcmp(argv[@as(c_int, 1)], "-h") == @as(c_int, 0)) or (strcmp(argv[@as(c_int, 1)], "--help") == @as(c_int, 0)))) return usage();
    _ = signal(SIGINT, greeter_signal);
    _ = signal(SIGTERM, greeter_signal);
    // SIG_IGN is the integer 1. aarch64 rejects that address for an aligned
    // function pointer, so the handler type has to be align(1).
    const SigIgn = ?*align(1) const fn (c_int) callconv(.c) void;
    const ignore_pipe = struct {
        extern "c" fn signal(sig: c_int, handler: SigIgn) SigIgn;
    }.signal;
    _ = ignore_pipe(SIGPIPE, @ptrFromInt(1));
    _ = memset(@ptrCast(@alignCast(&m)), 0, @sizeOf(@TypeOf(m)));
    m.font = getenv("ACWM_GREETER_FONT");
    if (!(m.font != null) or !(@as(c_int, m.font.*) != 0)) {
        m.font = @constCast("sans 11");
    }
    wl_list_init(&m.outputs);
    if (!greetd_connect()) return EXIT_FAILURE;
    m.display = wl_display_connect(null);
    if (!(m.display != null)) {
        _ = fprintf(stderr, "acwm-greeter: cannot connect to Wayland: %s\n", strerror(__errno_location().*));
        return EXIT_FAILURE;
    }
    m.xkb_ctx = xkb_context_new(XKB_CONTEXT_NO_FLAGS);
    if (!(m.xkb_ctx != null)) {
        _ = fprintf(stderr, "acwm-greeter: xkb_context_new failed\n");
        return EXIT_FAILURE;
    }
    m.registry = wl_display_get_registry(m.display);
    _ = wl_registry_add_listener(m.registry, &registry_listener, null);
    _ = wl_display_roundtrip(m.display);
    if (((!(m.compositor != null) or !(m.shm != null)) or !(m.layer_shell != null)) or !(m.seat != null)) {
        _ = fprintf(stderr, "acwm-greeter: missing Wayland globals (compositor/shm/layer-shell/seat)\n");
        return EXIT_FAILURE;
    }
    m.surface = wl_compositor_create_surface(m.compositor);
    m.layer_surface = zwlr_layer_shell_v1_get_layer_surface(m.layer_shell, m.surface, null, ZWLR_LAYER_SHELL_V1_LAYER_OVERLAY, "acwm-greeter");
    if (!(m.layer_surface != null)) {
        _ = fprintf(stderr, "acwm-greeter: layer surface creation failed\n");
        return EXIT_FAILURE;
    }
    zwlr_layer_surface_v1_set_anchor(m.layer_surface, @bitCast(@as(c_int, ((ZWLR_LAYER_SURFACE_V1_ANCHOR_TOP | ZWLR_LAYER_SURFACE_V1_ANCHOR_BOTTOM) | ZWLR_LAYER_SURFACE_V1_ANCHOR_LEFT) | ZWLR_LAYER_SURFACE_V1_ANCHOR_RIGHT)));
    zwlr_layer_surface_v1_set_exclusive_zone(m.layer_surface, -@as(c_int, 1));
    zwlr_layer_surface_v1_set_keyboard_interactivity(m.layer_surface, ZWLR_LAYER_SURFACE_V1_KEYBOARD_INTERACTIVITY_EXCLUSIVE);
    _ = zwlr_layer_surface_v1_add_listener(m.layer_surface, &layer_surface_listener, null);
    wl_surface_commit(m.surface);
    _ = wl_display_roundtrip(m.display);
    m.state = ST_USERNAME;
    m.input_secret = true;
    m.message[@as(c_int, 0)] = '\x00';
    m.scale = 1;
    greeter_refresh();
    while (m.running) {
        if (wl_display_dispatch(m.display) < @as(c_int, 0)) break;
    }
    zwlr_layer_surface_v1_destroy(m.layer_surface);
    wl_surface_destroy(m.surface);
    wl_display_disconnect(m.display);
    if (m.greetd_fd >= @as(c_int, 0)) {
        _ = close(m.greetd_fd);
    }
    return EXIT_SUCCESS;
}

pub fn main(init: std.process.Init) u8 {
    const args = init.minimal.args.vector;
    const argv: [*c][*c]u8 = @ptrCast(@constCast(args.ptr));
    return @intCast(client_main(@intCast(args.len), argv));
}
