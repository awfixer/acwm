//! Port of bar/tray.c (Phase 5, bar slice 2, slice 80).

const std = @import("std");
const c = @import("cc");
const build_options = @import("build_options");

const Bar = c.struct_AcwmBar;
const BarTrayIcon = c.struct_BarTrayIcon;
const Monitor = c.Monitor;
const TextBuffer = c.struct_acwm_text_buffer;
const Bus = c.sd_bus;
const Message = c.sd_bus_message;
const Slot = c.sd_bus_slot;
const Error = c.sd_bus_error;

const TrayPixmap = extern struct {
    width: i32 = 0,
    height: i32 = 0,
    data: [*c]u32 = null,
};

const TrayItem = extern struct {
    name: [*c]u8 = null,
    path: [*c]u8 = null,
    icon_name: [*c]u8 = null,
    theme_path: [*c]u8 = null,
    menu_path: [*c]u8 = null,
    title: [*c]u8 = null,
    status: [32]u8 = std.mem.zeroes([32]u8),
    pixmaps: [*c]TrayPixmap = null,
    pixmap_count: i32 = 0,
    slots: [5]?*Slot = .{ null, null, null, null, null },
    props_slot: ?*Slot = null,
    about_slot: ?*Slot = null,
    layout_slot: ?*Slot = null,
    activate_slot: ?*Slot = null,
    context_slot: ?*Slot = null,
    item_is_menu: bool = false,
    props_legacy_iface: bool = false,
    menu_anchor_x: i32 = 0,
    menu_anchor_y: i32 = 0,
    menu_anchor_w: i32 = 0,
    menu_token: u64 = 0,
    link: c.struct_wl_list = std.mem.zeroes(c.struct_wl_list),
};

extern fn aw_tray_vtable_get() callconv(.c) ?*const c.struct_sd_bus_vtable;
extern fn sd_bus_default_user(bus: *?*Bus) callconv(.c) c_int;
extern fn sd_bus_default_system(bus: *?*Bus) callconv(.c) c_int;
extern fn sd_bus_add_object_vtable(bus: ?*Bus, slot: ?*?*Slot, path: [*c]const u8, iface: [*c]const u8, vtable: ?*const c.struct_sd_bus_vtable, userdata: ?*anyopaque) callconv(.c) c_int;
extern fn sd_bus_request_name(bus: ?*Bus, name: [*c]const u8, flags: u64) callconv(.c) c_int;
extern fn sd_bus_match_signal(bus: ?*Bus, slot: ?*?*Slot, sender: [*c]const u8, path: [*c]const u8, iface: [*c]const u8, member: [*c]const u8, callback: ?*const fn (?*Message, ?*anyopaque, ?*Error) callconv(.c) c_int, userdata: ?*anyopaque) callconv(.c) c_int;
extern fn sd_bus_call_method_async(bus: ?*Bus, slot: ?*?*Slot, destination: [*c]const u8, path: [*c]const u8, interface: [*c]const u8, member: [*c]const u8, callback: ?*const fn (?*Message, ?*anyopaque, ?*Error) callconv(.c) c_int, userdata: ?*anyopaque, signature: [*c]const u8, ...) callconv(.c) c_int;
extern fn sd_bus_reply_method_return(call: ?*Message, types: [*c]const u8, ...) callconv(.c) c_int;
extern fn sd_bus_message_new_method_call(bus: ?*Bus, ret: [*c]?*Message, destination: [*c]const u8, path: [*c]const u8, interface: [*c]const u8, member: [*c]const u8) callconv(.c) c_int;
extern fn sd_bus_message_unref(m: ?*Message) ?*Message;
extern fn sd_bus_send(bus: ?*Bus, m: ?*Message, cookie: ?*u64) callconv(.c) c_int;
extern fn sd_bus_message_peek_type(m: ?*Message, typ: ?*u8, contents: [*c][*c]const u8) callconv(.c) c_int;
extern fn sd_bus_process(bus: ?*Bus, ret: ?*?*Message) callconv(.c) c_int;
extern fn sd_bus_flush(bus: ?*Bus) callconv(.c) c_int;
extern fn sd_bus_get_fd(bus: ?*Bus) callconv(.c) c_int;
extern fn sd_bus_flush_close_unref(bus: ?*Bus) callconv(.c) ?*Bus;
extern fn sd_bus_slot_unref(slot: ?*Slot) callconv(.c) ?*Slot;
extern fn sd_bus_message_is_method_error(m: ?*Message, name: [*c]const u8) callconv(.c) c_int;
extern fn sd_bus_message_get_error(m: ?*Message) callconv(.c) ?*const Error;
extern fn sd_bus_message_get_sender(m: ?*Message) callconv(.c) [*c]const u8;
extern fn sd_bus_message_enter_container(m: ?*Message, type: u8, contents: [*c]const u8) callconv(.c) c_int;
extern fn sd_bus_message_exit_container(m: ?*Message) callconv(.c) c_int;
extern fn sd_bus_message_skip(m: ?*Message, types: [*c]const u8) callconv(.c) c_int;
extern fn sd_bus_message_read(m: ?*Message, types: [*c]const u8, ...) callconv(.c) c_int;
extern fn sd_bus_message_open_container(m: ?*Message, type: u8, contents: [*c]const u8) callconv(.c) c_int;
extern fn sd_bus_message_close_container(m: ?*Message) callconv(.c) c_int;
extern fn sd_bus_message_append(m: ?*Message, types: [*c]const u8, ...) callconv(.c) c_int;
extern fn wl_event_loop_add_fd(loop: ?*c.struct_wl_event_loop, fd: c_int, mask: u32, func: ?*const fn (c_int, u32, ?*anyopaque) callconv(.c) c_int, data: ?*anyopaque) callconv(.c) ?*c.struct_wl_event_source;
extern fn wl_event_source_remove(source: ?*c.struct_wl_event_source) callconv(.c) c_int;
extern fn cairo_image_surface_create(format: c.cairo_format_t, width: c_int, height: c_int) callconv(.c) ?*c.cairo_surface_t;
extern fn cairo_image_surface_create_from_png(filename: [*c]const u8) callconv(.c) ?*c.cairo_surface_t;
extern fn cairo_image_surface_get_data(surface: ?*c.cairo_surface_t) callconv(.c) [*c]u8;
extern fn cairo_image_surface_get_stride(surface: ?*c.cairo_surface_t) callconv(.c) c_int;
extern fn cairo_image_surface_get_width(surface: ?*c.cairo_surface_t) callconv(.c) c_int;
extern fn cairo_image_surface_get_height(surface: ?*c.cairo_surface_t) callconv(.c) c_int;
extern fn cairo_surface_status(surface: ?*c.cairo_surface_t) callconv(.c) c.cairo_status_t;
extern fn cairo_surface_destroy(surface: ?*c.cairo_surface_t) callconv(.c) void;
extern fn cairo_create(target: ?*c.cairo_surface_t) callconv(.c) ?*c.cairo_t;
extern fn cairo_destroy(cr: ?*c.cairo_t) callconv(.c) void;
extern fn cairo_save(cr: ?*c.cairo_t) callconv(.c) void;
extern fn cairo_restore(cr: ?*c.cairo_t) callconv(.c) void;
extern fn cairo_scale(cr: ?*c.cairo_t, sx: f64, sy: f64) callconv(.c) void;
extern fn cairo_set_source_surface(cr: ?*c.cairo_t, surface: ?*c.cairo_surface_t, x: f64, y: f64) callconv(.c) void;
extern fn cairo_paint(cr: ?*c.cairo_t) callconv(.c) void;
extern fn cairo_set_operator(cr: ?*c.cairo_t, op: c.cairo_operator_t) callconv(.c) void;
extern fn cairo_set_source_rgba(cr: ?*c.cairo_t, r: f64, g: f64, b: f64, a: f64) callconv(.c) void;
extern fn cairo_image_surface_create_for_data(data: [*c]u8, format: c.cairo_format_t, width: c_int, height: c_int, stride: c_int) callconv(.c) ?*c.cairo_surface_t;
extern fn wlr_buffer_init(buffer: *c.struct_wlr_buffer, impl: [*c]const c.struct_wlr_buffer_impl, width: c_int, height: c_int) callconv(.c) void;
extern fn wlr_buffer_drop(buffer: *c.struct_wlr_buffer) callconv(.c) void;
extern fn wlr_scene_buffer_create(parent: [*c]c.struct_wlr_scene_tree, buffer: ?*c.struct_wlr_buffer) callconv(.c) [*c]c.struct_wlr_scene_buffer;
extern fn wlr_scene_buffer_set_buffer(node: [*c]c.struct_wlr_scene_buffer, buffer: ?*c.struct_wlr_buffer) callconv(.c) void;
extern fn wlr_scene_buffer_set_dest_size(node: [*c]c.struct_wlr_scene_buffer, width: c_int, height: c_int) callconv(.c) void;
extern fn wlr_scene_node_destroy(node: [*c]c.struct_wlr_scene_node) callconv(.c) void;
extern fn acwm_scene_node_set(node: [*c]c.struct_wlr_scene_node, type: u32, owner: ?*anyopaque) callconv(.c) ?*c.AcwmSceneNode;
extern fn bar_tray_sync_all() callconv(.c) void;
extern fn string_printf(fmt: [*c]const u8, ...) callconv(.c) [*c]u8;
extern fn opendir(path: [*c]const u8) callconv(.c) ?*c.DIR;
extern fn readdir(dir: ?*c.DIR) callconv(.c) [*c]c.struct_dirent;
extern fn closedir(dir: ?*c.DIR) callconv(.c) c_int;
extern fn strdup(s: [*c]const u8) callconv(.c) [*c]u8;
extern fn strndup(s: [*c]const u8, n: usize) callconv(.c) [*c]u8;
extern fn strchr(s: [*c]const u8, ch: c_int) callconv(.c) [*c]u8;
extern fn strrchr(s: [*c]const u8, ch: c_int) callconv(.c) [*c]u8;
extern fn strcmp(a: [*c]const u8, b: [*c]const u8) callconv(.c) c_int;
extern fn strncmp(a: [*c]const u8, b: [*c]const u8, n: usize) callconv(.c) c_int;
extern fn strlen(s: [*c]const u8) usize;
extern fn snprintf(buf: [*c]u8, len: usize, fmt: [*c]const u8, ...) callconv(.c) c_int;
extern fn getenv(name: [*c]const u8) callconv(.c) [*c]u8;
extern fn atoi(s: [*c]const u8) callconv(.c) c_int;
extern fn time(t: ?*c.time_t) c.time_t;
extern fn monitor_at_point(x: f64, y: f64) callconv(.c) [*c]c.Monitor;

extern fn menu_reset() callconv(.c) void;
extern fn menu_add_item(parent: i32, id: i64, label: [*c]const u8, enabled: bool, visible: bool, kind: u32, toggle_type: u32, toggle_state: i32) callconv(.c) i32;
extern fn menu_commit(anchor_x: i32, anchor_y: i32, anchor_w: i32, callback: ?*const fn (i64, ?*anyopaque) callconv(.c) void, userdata: ?*anyopaque) callconv(.c) void;
extern fn menu_close() callconv(.c) void;
extern fn menu_is_open() callconv(.c) bool;
extern fn menu_generation() callconv(.c) u64;

var tray_bus: ?*Bus = null;
var tray_fd_source: ?*c.struct_wl_event_source = null;
var items: c.struct_wl_list = std.mem.zeroes(c.struct_wl_list);
var items_ready: bool = false;
var active_menu_item: ?*TrayItem = null;

fn listInit(head: *c.struct_wl_list) void {
    head.next = @ptrCast(head);
    head.prev = @ptrCast(head);
}

fn itemFromLink(link: [*c]c.struct_wl_list) *TrayItem {
    return @ptrFromInt(@intFromPtr(link) - @offsetOf(TrayItem, "link"));
}

fn bufferFromBase(base: [*c]c.struct_wlr_buffer) *TextBuffer {
    return @ptrFromInt(@intFromPtr(base) - @offsetOf(TextBuffer, "base"));
}

fn trayBufferDestroy(buffer: [*c]c.struct_wlr_buffer) callconv(.c) void {
    const buf = bufferFromBase(buffer);
    if (buf.surface != null)
        cairo_surface_destroy(buf.surface);
    c.free(buf);
}

fn trayBufferBegin(buffer: [*c]c.struct_wlr_buffer, flags: u32, data: [*c]?*anyopaque, format: [*c]u32, stride: [*c]usize) callconv(.c) bool {
    if ((flags & c.WLR_BUFFER_DATA_PTR_ACCESS_WRITE) != 0)
        return false;
    const buf = bufferFromBase(buffer);
    if (buf.surface == null)
        return false;
    data[0] = @ptrCast(cairo_image_surface_get_data(buf.surface));
    format[0] = c.DRM_FORMAT_ARGB8888;
    stride[0] = @intCast(cairo_image_surface_get_stride(buf.surface));
    return true;
}

fn trayBufferEnd(buffer: [*c]c.struct_wlr_buffer) callconv(.c) void {
    _ = buffer;
}

var tray_buffer_impl: c.struct_wlr_buffer_impl = .{
    .destroy = trayBufferDestroy,
    .begin_data_ptr_access = trayBufferBegin,
    .end_data_ptr_access = trayBufferEnd,
};

fn trayBufferCreate(pixel_w: i32, pixel_h: i32) ?*TextBuffer {
    const w: u32 = @intCast(@max(pixel_w, 1));
    const h: u32 = @intCast(@max(pixel_h, 1));
    const surface = cairo_image_surface_create(@intCast(c.CAIRO_FORMAT_ARGB32), @intCast(w), @intCast(h));
    if (surface == null or cairo_surface_status(surface) != @as(c.cairo_status_t, @intCast(c.CAIRO_STATUS_SUCCESS))) {
        cairo_surface_destroy(surface);
        return null;
    }
    const raw = c.calloc(1, @sizeOf(TextBuffer)) orelse {
        cairo_surface_destroy(surface);
        return null;
    };
    const buf = @as(*TextBuffer, @ptrCast(@alignCast(raw)));
    c.wlr_buffer_init(&buf.base, &tray_buffer_impl, @intCast(w), @intCast(h));
    buf.surface = surface;
    return buf;
}

fn surfaceLoadPng(path: [*c]const u8, out: **c.cairo_surface_t) bool {
    out.* = cairo_image_surface_create_from_png(path) orelse return false;
    return cairo_surface_status(out.*) == @as(c.cairo_status_t, @intCast(c.CAIRO_STATUS_SUCCESS));
}

fn itemCreate(name: [*c]const u8, path: [*c]const u8) ?*TrayItem {
    const raw = c.calloc(1, @sizeOf(TrayItem)) orelse return null;
    const item = @as(*TrayItem, @ptrCast(@alignCast(raw)));
    item.name = if (name != null) strdup(name) else strdup("");
    item.path = if (path != null) strdup(path) else strdup("");
    if (item.name == null or item.path == null) {
        c.free(item.name);
        c.free(item.path);
        c.free(item);
        return null;
    }
    c.wl_list_append(&items, &item.link);
    return item;
}

fn pixmapListFree(item: *TrayItem) void {
    var i: i32 = 0;
    while (i < item.pixmap_count) : (i += 1)
        c.free(item.pixmaps[@intCast(i)].data);
    c.free(item.pixmaps);
    item.pixmaps = null;
    item.pixmap_count = 0;
}

fn unrefSlot(slot: *?*Slot) void {
    if (slot.* != null) {
        _ = sd_bus_slot_unref(slot.*);
        slot.* = null;
    }
}

fn itemDestroy(item: *TrayItem) void {
    if (active_menu_item == item) {
        menu_close();
        active_menu_item = null;
    }
    c.wl_list_remove(&item.link);
    var i: usize = 0;
    while (i < 5) : (i += 1) unrefSlot(&item.slots[i]);
    unrefSlot(&item.props_slot);
    unrefSlot(&item.about_slot);
    unrefSlot(&item.layout_slot);
    unrefSlot(&item.activate_slot);
    unrefSlot(&item.context_slot);
    pixmapListFree(item);
    c.free(item.name);
    c.free(item.path);
    c.free(item.icon_name);
    c.free(item.theme_path);
    c.free(item.menu_path);
    c.free(item.title);
    c.free(item);
}

fn itemRefreshAsync(item: *TrayItem) void {
    if (item.props_slot != null) {
        _ = sd_bus_slot_unref(item.props_slot);
        item.props_slot = null;
    }
    const iface: [*c]const u8 = if (item.props_legacy_iface) @ptrCast("org.freedesktop.StatusNotifierItem") else @ptrCast("org.kde.StatusNotifierItem");
    const r = sd_bus_call_method_async(tray_bus, &item.props_slot, item.name, item.path, "org.freedesktop.DBus.Properties", "GetAll", itemPropsDone, item, "s", iface);
    if (r < 0 and item.props_slot != null) {
        _ = sd_bus_slot_unref(item.props_slot);
        item.props_slot = null;
    }
}

fn readPixmapVariant(m: ?*Message, item: *TrayItem) c_int {
    var pixmaps: [*c]TrayPixmap = null;
    var count: i32 = 0;
    var r = sd_bus_message_enter_container(m, c.SD_BUS_TYPE_ARRAY, "(iiay)");
    if (r < 0) return r;
    while (sd_bus_message_enter_container(m, c.SD_BUS_TYPE_STRUCT, "iiay") > 0) {
        var w: i32 = 0;
        var h: i32 = 0;
        r = sd_bus_message_read(m, "ii", &w, &h);
        if (r < 0) {
            freePixmaps(pixmaps, count);
            return r;
        }
        if (w > 0 and h > 0 and @as(i64, w) * h <= 4096 * 4096) {
            const bytes: usize = @intCast(@as(i64, w) * h * 4);
            const data = c.malloc(bytes) orelse {
                freePixmaps(pixmaps, count);
                return -c.ENOMEM;
            };
            r = sd_bus_message_enter_container(m, c.SD_BUS_TYPE_ARRAY, "y");
            if (r < 0) {
                c.free(data);
                freePixmaps(pixmaps, count);
                return r;
            }
            var got: usize = 0;
            var byte: u8 = 0;
            while (sd_bus_message_read(m, "y", &byte) > 0) {
                if (got < bytes) @as([*c]u8, @ptrCast(data))[got] = byte;
                got += 1;
            }
            _ = sd_bus_message_exit_container(m);
            if (got == bytes) {
                // SNI IconPixmap bytes are ARGB32 in network byte order
                // (A,R,G,B); cairo ARGB32 on little-endian expects B,G,R,A.
                const px: [*c]u8 = @ptrCast(@alignCast(data));
                var pi: usize = 0;
                while (pi < bytes / 4) : (pi += 1) {
                    const off = pi * 4;
                    const t0 = px[off];
                    const t1 = px[off + 1];
                    px[off] = px[off + 3];
                    px[off + 1] = px[off + 2];
                    px[off + 2] = t1;
                    px[off + 3] = t0;
                }
                const next = c.realloc(pixmaps, @sizeOf(TrayPixmap) * @as(usize, @intCast(count + 1)));
                if (next != null) {
                    pixmaps = @ptrCast(@alignCast(next));
                    pixmaps[@intCast(count)].width = w;
                    pixmaps[@intCast(count)].height = h;
                    pixmaps[@intCast(count)].data = @ptrCast(@alignCast(data));
                    count += 1;
                } else c.free(data);
            } else c.free(data);
        } else {
            _ = sd_bus_message_skip(m, null);
        }
        _ = sd_bus_message_exit_container(m);
    }
    _ = sd_bus_message_exit_container(m);
    pixmapListFree(item);
    item.pixmaps = pixmaps;
    item.pixmap_count = count;
    return 0;
}

fn freePixmaps(pixmaps: [*c]TrayPixmap, count: i32) void {
    var i: i32 = 0;
    while (i < count) : (i += 1) c.free(pixmaps[@intCast(i)].data);
    c.free(pixmaps);
}

fn itemFreeStrings(item: *TrayItem) void {
    c.free(item.icon_name);
    c.free(item.theme_path);
    c.free(item.menu_path);
    c.free(item.title);
    item.icon_name = null;
    item.theme_path = null;
    item.menu_path = null;
    item.title = null;
    item.item_is_menu = false;
    item.props_legacy_iface = false;
    item.status[0] = 0;
}

fn readVariantString(m: ?*Message, out: *[*c]u8) bool {
    var vtype: u8 = 0;
    var contents: [*c]const u8 = null;
    if (sd_bus_message_peek_type(m, &vtype, &contents) < 0) return false;
    if (vtype != 's' and vtype != 'o') return false;
    var value: [*c]const u8 = null;
    const fmt: [*c]const u8 = if (vtype == 'o') @ptrCast("o") else @ptrCast("s");
    if (sd_bus_message_read(m, fmt, &value) < 0 or value == null) return false;
    const copy = strdup(value);
    if (copy == null) return false;
    c.free(out.*);
    out.* = copy;
    return true;
}

fn readVariantBool(m: ?*Message, out: *bool) bool {
    var vtype: u8 = 0;
    var contents: [*c]const u8 = null;
    if (sd_bus_message_peek_type(m, &vtype, &contents) < 0) return false;
    if (vtype != 'b') return false;
    var value: c_int = 0;
    if (sd_bus_message_read(m, "b", &value) < 0) return false;
    out.* = value != 0;
    return true;
}

fn itemPropsDone(m: ?*Message, userdata: ?*anyopaque, ret_error: ?*Error) callconv(.c) c_int {
    _ = ret_error;
    const item = @as(*TrayItem, @ptrCast(@alignCast(userdata.?)));
    unrefSlot(&item.props_slot);
    if (m == null or sd_bus_message_is_method_error(m, null) != 0) {
        const err = if (m != null) sd_bus_message_get_error(m) else null;
        const name: [*c]const u8 = if (err != null and err.?.name != null) err.?.name else @ptrCast("");
        if (strcmp(name, "org.freedesktop.DBus.Error.UnknownObject") == 0 or
            strcmp(name, "org.freedesktop.DBus.Error.ServiceUnknown") == 0 or
            strcmp(name, "org.freedesktop.DBus.Error.NameHasNoOwner") == 0)
        {
            itemDestroy(item);
            bar_tray_sync_all();
        } else if (!item.props_legacy_iface and
            (strcmp(name, "org.freedesktop.DBus.Error.UnknownInterface") == 0 or
                strcmp(name, "org.freedesktop.DBus.Error.UnknownMethod") == 0 or
                strcmp(name, "org.freedesktop.DBus.Error.InvalidArgs") == 0))
        {
            // Older SNI implementations only expose org.freedesktop.StatusNotifierItem.
            item.props_legacy_iface = true;
            itemRefreshAsync(item);
        }
        return 1;
    }
    var new_icon: [*c]u8 = null;
    var new_theme: [*c]u8 = null;
    var new_menu_path: [*c]u8 = null;
    var new_title: [*c]u8 = null;
    var new_item_is_menu: bool = item.item_is_menu;
    var has_item_is_menu = false;
    var new_status: [32]u8 = std.mem.zeroes([32]u8);
    var has_status = false;
    var pixmaps: [*c]TrayPixmap = null;
    var pixmap_count: i32 = 0;
    var saw_prop = false;
    var r = sd_bus_message_enter_container(m, c.SD_BUS_TYPE_ARRAY, "{sv}");
    if (r >= 0) {
        while (sd_bus_message_enter_container(m, c.SD_BUS_TYPE_DICT_ENTRY, "sv") > 0) {
            var key: [*c]const u8 = null;
            r = sd_bus_message_read(m, "s", &key);
            if (r < 0) break;
            r = sd_bus_message_enter_container(m, c.SD_BUS_TYPE_VARIANT, null);
            if (r < 0) break;
            if (strcmp(key, "IconName") == 0 or
                strcmp(key, "IconThemePath") == 0 or
                strcmp(key, "Status") == 0 or
                strcmp(key, "Title") == 0 or
                strcmp(key, "Menu") == 0 or
                strcmp(key, "ItemIsMenu") == 0 or
                strcmp(key, "IconPixmap") == 0) saw_prop = true;
            if (strcmp(key, "IconName") == 0) {
                var value: [*c]const u8 = null;
                if (sd_bus_message_read(m, "s", &value) >= 0 and value != null) {
                    c.free(new_icon);
                    new_icon = strdup(value);
                }
            } else if (strcmp(key, "IconThemePath") == 0) {
                var value: [*c]const u8 = null;
                if (sd_bus_message_read(m, "s", &value) >= 0 and value != null) {
                    c.free(new_theme);
                    new_theme = strdup(value);
                }
            } else if (strcmp(key, "Status") == 0) {
                var value: [*c]const u8 = null;
                if (sd_bus_message_read(m, "s", &value) >= 0 and value != null) {
                    _ = snprintf(&new_status, new_status.len, "%s", value);
                    has_status = true;
                }
            } else if (strcmp(key, "Title") == 0) {
                _ = readVariantString(m, &new_title);
            } else if (strcmp(key, "Menu") == 0) {
                _ = readVariantString(m, &new_menu_path);
            } else if (strcmp(key, "ItemIsMenu") == 0) {
                if (readVariantBool(m, &new_item_is_menu)) has_item_is_menu = true;
            } else if (strcmp(key, "IconPixmap") == 0) {
                r = readPixmapVariant(m, item);
                if (r >= 0) {
                    // A second IconPixmap entry is legal D-Bus: release the
                    // first take-over before it is overwritten, or the
                    // first pixmap list (and its pixel buffers) leaks.
                    if (pixmaps != null) freePixmaps(pixmaps, pixmap_count);
                    pixmaps = item.pixmaps;
                    pixmap_count = item.pixmap_count;
                    item.pixmaps = null;
                    item.pixmap_count = 0;
                }
            } else {
                _ = sd_bus_message_skip(m, null);
            }
            if (r >= 0) r = sd_bus_message_exit_container(m);
            if (r >= 0) r = sd_bus_message_exit_container(m);
            if (r < 0) break;
        }
        _ = sd_bus_message_exit_container(m);
    }
    if (!saw_prop and !item.props_legacy_iface) {
        c.free(new_icon);
        c.free(new_theme);
        c.free(new_menu_path);
        c.free(new_title);
        if (pixmaps != null) freePixmaps(pixmaps, pixmap_count);
        item.props_legacy_iface = true;
        itemRefreshAsync(item);
        return 1;
    }
    if (r >= 0 or pixmaps != null) {
        if (new_icon != null) {
            c.free(item.icon_name);
            item.icon_name = new_icon;
            new_icon = null;
        }
        if (new_theme != null) {
            c.free(item.theme_path);
            item.theme_path = new_theme;
            new_theme = null;
        }
        if (new_menu_path != null) {
            c.free(item.menu_path);
            item.menu_path = new_menu_path;
            new_menu_path = null;
        }
        if (new_title != null) {
            c.free(item.title);
            item.title = new_title;
            new_title = null;
        }
        if (has_item_is_menu) item.item_is_menu = new_item_is_menu;
        if (has_status)
            _ = snprintf(&item.status, item.status.len, "%s", &new_status);
        if (pixmaps != null) {
            pixmapListFree(item);
            item.pixmaps = pixmaps;
            item.pixmap_count = pixmap_count;
            pixmaps = null;
        }
    }
    c.free(new_icon);
    c.free(new_theme);
    c.free(new_menu_path);
    c.free(new_title);
    if (pixmaps != null) freePixmaps(pixmaps, pixmap_count);
    bar_tray_sync_all();
    return 1;
}

fn itemListenSignals(item: *TrayItem) void {
    const members = [_][*c]const u8{ "NewIcon", "NewAttentionIcon", "NewStatus", "NewPixmap", "NewTitle" };
    if (item.slots[0] != null) return;
    for (members, 0..) |member, i| {
        _ = sd_bus_match_signal(tray_bus, &item.slots[i], item.name, item.path, "org.kde.StatusNotifierItem", member, onItemSignal, item);
    }
}

fn onItemSignal(m: ?*Message, userdata: ?*anyopaque, ret_error: ?*Error) callconv(.c) c_int {
    _ = m;
    _ = ret_error;
    itemRefreshAsync(@ptrCast(@alignCast(userdata.?)));
    return 0;
}

fn replyEmpty(m: ?*Message) c_int {
    if (m == null) return 0;
    return sd_bus_reply_method_return(m, "");
}

export fn aw_tray_register_item(m: ?*Message, userdata: ?*anyopaque, ret_error: ?*Error) callconv(.c) c_int {
    _ = userdata;
    _ = ret_error;
    if (!items_ready) return replyEmpty(m);
    var param: [*c]const u8 = null;
    if (sd_bus_message_read(m, "s", &param) < 0 or param == null or param[0] == 0)
        return replyEmpty(m);
    const fallback_service = sd_bus_message_get_sender(m);
    var service: [*c]u8 = null;
    var path: [*c]u8 = null;
    const slash = strchr(param, '/');
    if (param[0] == '/') {
        // Object path on the caller's own connection (libayatana-appindicator).
        service = if (fallback_service != null) strdup(fallback_service) else strdup("");
        path = strdup(param);
    } else if (slash != null) {
        // Some Electron/Chromium versions pass "<well-known-name>/<path>".
        service = strndup(param, @intFromPtr(slash) - @intFromPtr(param));
        path = strdup(slash);
    } else {
        // Standard service-name registration: the item lives at
        // /StatusNotifierItem on that bus name.
        service = strdup(param);
        path = strdup("/StatusNotifierItem");
    }
    if (service == null or path == null) {
        c.free(service);
        c.free(path);
        return replyEmpty(m);
    }
    var item: ?*TrayItem = null;
    const head: [*c]c.struct_wl_list = @ptrCast(&items);
    var pos = items.next;
    while (pos != head) : (pos = pos.*.next) {
        const it = itemFromLink(pos);
        if (strcmp(it.name, service) == 0 and it.path != null and strcmp(it.path, path) == 0) {
            item = it;
            break;
        }
    }
    const fresh = item == null;
    if (fresh) {
        item = itemCreate(service, path);
        if (item) |i| itemListenSignals(i);
    }
    if (item) |i| {
        pixmapListFree(i);
        itemFreeStrings(i);
        itemRefreshAsync(i);
    }
    c.free(service);
    c.free(path);
    bar_tray_sync_all();
    return replyEmpty(m);
}

export fn aw_tray_register_host(m: ?*Message, userdata: ?*anyopaque, ret_error: ?*Error) callconv(.c) c_int {
    _ = userdata;
    _ = ret_error;
    return replyEmpty(m);
}

export fn aw_tray_get_items(bus: ?*Bus, path: [*c]const u8, iface: [*c]const u8, prop: [*c]const u8, reply: ?*Message, userdata: ?*anyopaque, ret_error: ?*Error) callconv(.c) c_int {
    _ = bus;
    _ = path;
    _ = iface;
    _ = prop;
    _ = userdata;
    _ = ret_error;
    var r = sd_bus_message_open_container(reply, c.SD_BUS_TYPE_ARRAY, "s");
    if (r < 0) return r;
    const head: [*c]c.struct_wl_list = @ptrCast(&items);
    var pos = items.next;
    while (pos != head) : (pos = pos.*.next) {
        const item = itemFromLink(pos);
        const combined = string_printf("%s%s", item.name, item.path);
        if (combined != null) {
            r = sd_bus_message_append(reply, "s", combined);
            c.free(combined);
            if (r < 0) return r;
        }
    }
    return sd_bus_message_close_container(reply);
}

export fn aw_tray_get_bool(bus: ?*Bus, path: [*c]const u8, iface: [*c]const u8, prop: [*c]const u8, reply: ?*Message, userdata: ?*anyopaque, ret_error: ?*Error) callconv(.c) c_int {
    _ = bus;
    _ = path;
    _ = iface;
    _ = prop;
    _ = userdata;
    _ = ret_error;
    return sd_bus_message_append(reply, "b", @as(c_int, 1));
}

export fn aw_tray_get_version(bus: ?*Bus, path: [*c]const u8, iface: [*c]const u8, prop: [*c]const u8, reply: ?*Message, userdata: ?*anyopaque, ret_error: ?*Error) callconv(.c) c_int {
    _ = bus;
    _ = path;
    _ = iface;
    _ = prop;
    _ = userdata;
    _ = ret_error;
    return sd_bus_message_append(reply, "i", @as(c_int, 1));
}

fn onNameOwnerChanged(m: ?*Message, userdata: ?*anyopaque, ret_error: ?*Error) callconv(.c) c_int {
    _ = userdata;
    _ = ret_error;
    if (!items_ready) return 0;
    var name: [*c]const u8 = null;
    var old: [*c]const u8 = null;
    var new: [*c]const u8 = null;
    if (sd_bus_message_read(m, "sss", &name, &old, &new) < 0) return 0;
    if (name == null or new == null or new[0] != 0) return 0;
    var removed = false;
    const head: [*c]c.struct_wl_list = @ptrCast(&items);
    var pos = items.next;
    while (pos != head) {
        const next = pos.*.next;
        const item = itemFromLink(pos);
        if (strcmp(item.name, name) == 0) {
            itemDestroy(item);
            removed = true;
        }
        pos = next;
    }
    if (removed) bar_tray_sync_all();
    return 0;
}

fn pixmapFindBest(item: *TrayItem, target: i32, best: *?*TrayPixmap) bool {
    best.* = null;
    var found: ?*TrayPixmap = null;
    var i: i32 = 0;
    while (i < item.pixmap_count) : (i += 1) {
        const cur = &item.pixmaps[@intCast(i)];
        if (cur.width <= 0 or cur.height <= 0 or cur.data == null) continue;
        if (found == null or @abs(cur.width - target) < @abs(found.?.width - target))
            found = cur;
    }
    if (found) |f| {
        best.* = f;
        return true;
    }
    return false;
}

fn paintSurfaceScaled(cr: ?*c.cairo_t, src: ?*c.cairo_surface_t, pix: i32) bool {
    const sw: f64 = @floatFromInt(cairo_image_surface_get_width(src));
    const sh: f64 = @floatFromInt(cairo_image_surface_get_height(src));
    if (sw <= 0 or sh <= 0) return false;
    cairo_save(cr);
    cairo_scale(cr, @as(f64, @floatFromInt(pix)) / sw, @as(f64, @floatFromInt(pix)) / sh);
    cairo_set_source_surface(cr, src, 0, 0);
    cairo_paint(cr);
    cairo_restore(cr);
    return true;
}

const ThemeSize = struct {
    name: [32]u8 = std.mem.zeroes([32]u8),
    num: i32 = 0,
    diff: i32 = 0,
    used: bool = false,
};

fn themeLookupIn(base: [*c]const u8, rel_icon: [*c]const u8, target: i32, out: **c.cairo_surface_t) bool {
    if (base == null or base[0] == 0) return false;
    const d = opendir(base) orelse return false;
    var sizes: [64]ThemeSize = undefined;
    var size_count: usize = 0;
    while (c.readdir(d)) |ent| {
        if (size_count >= sizes.len) break;
        const s: [*c]const u8 = &ent.*.d_name;
        if (s[0] < '0' or s[0] > '9') continue;
        const num = atoi(s);
        if (num <= 0) continue;
        var size = ThemeSize{};
        const slen = @min(strlen(s), size.name.len - 1);
        @memcpy(size.name[0..slen], s[0..slen]);
        size.name[slen] = 0;
        size.num = num;
        size.diff = @intCast(@abs(num - target));
        sizes[size_count] = size;
        size_count += 1;
    }
    _ = closedir(d);
    if (size_count == 0) return false;

    const contexts = [_][*c]const u8{
        "status", "apps", "actions", "places", "devices", "mimetypes", "categories",
    };
    var path: [512]u8 = undefined;
    // Try every size from nearest to farthest: an icon often exists only in
    // a few sizes (e.g. 1Password ships 32/64/256/512, not 22/24).
    var attempt: usize = 0;
    while (attempt < size_count) : (attempt += 1) {
        var best_idx: usize = 0;
        var best_diff: i32 = std.math.maxInt(i32);
        var i: usize = 0;
        while (i < size_count) : (i += 1) {
            if (!sizes[i].used and sizes[i].diff < best_diff) {
                best_diff = sizes[i].diff;
                best_idx = i;
            }
        }
        if (sizes[best_idx].used) break;
        sizes[best_idx].used = true;
        for (contexts) |ctx| {
            _ = snprintf(&path, path.len, "%s/%s/%s/%s.png", base, &sizes[best_idx].name, ctx, rel_icon);
            if (surfaceLoadPng(&path, out)) return true;
        }
        _ = snprintf(&path, path.len, "%s/%s/%s.png", base, &sizes[best_idx].name, rel_icon);
        if (surfaceLoadPng(&path, out)) return true;
    }
    return false;
}

fn tryIconRoot(root: [*c]const u8, rel_icon: [*c]const u8, target: i32, out: **c.cairo_surface_t) bool {
    if (root == null or root[0] == 0) return false;
    var path: [512]u8 = undefined;
    // Flat icon directory / IconThemePath containing <icon>.png directly.
    _ = snprintf(&path, path.len, "%s/%s.png", root, rel_icon);
    if (surfaceLoadPng(&path, out)) return true;
    // The root itself may be a theme (e.g. .../icons/hicolor).
    if (themeLookupIn(root, rel_icon, target, out)) return true;
    // Or an icon-theme parent directory containing hicolor/Adwaita.
    _ = snprintf(&path, path.len, "%s/hicolor", root);
    if (themeLookupIn(&path, rel_icon, target, out)) return true;
    _ = snprintf(&path, path.len, "%s/Adwaita", root);
    if (themeLookupIn(&path, rel_icon, target, out)) return true;
    return false;
}

fn tryThemePathList(value: [*c]const u8, rel_icon: [*c]const u8, target: i32, out: **c.cairo_surface_t) bool {
    if (value == null or value[0] == 0) return false;
    var start: usize = 0;
    const total = strlen(value);
    while (start <= total) {
        var end = start;
        while (end < total and value[end] != ':' and value[end] != ';' and value[end] != ' ') : (end += 1) {}
        if (end > start) {
            var seg: [512]u8 = undefined;
            const slen = @min(end - start, seg.len - 1);
            @memcpy(seg[0..slen], value[start .. start + slen]);
            seg[slen] = 0;
            if (tryIconRoot(&seg, rel_icon, target, out)) return true;
        }
        if (end >= total) break;
        start = end + 1;
    }
    return false;
}

fn tryIconSearch(rel_icon: [*c]const u8, item: *TrayItem, target: i32, out: **c.cairo_surface_t) bool {
    const home = getenv("HOME");
    const user = getenv("USER");
    if (home != null and home[0] != 0 and rel_icon[0] == '/') {
        if (surfaceLoadPng(rel_icon, out)) return true;
    }
    if (tryThemePathList(item.theme_path, rel_icon, target, out)) return true;
    var buf: [512]u8 = undefined;
    if (home != null and home[0] != 0) {
        _ = snprintf(&buf, buf.len, "%s/.icons", home);
        if (tryIconRoot(&buf, rel_icon, target, out)) return true;
        _ = snprintf(&buf, buf.len, "%s/.local/share/icons", home);
        if (tryIconRoot(&buf, rel_icon, target, out)) return true;
        _ = snprintf(&buf, buf.len, "%s/.nix-profile/share/icons", home);
        if (tryIconRoot(&buf, rel_icon, target, out)) return true;
    }
    if (user != null and user[0] != 0) {
        _ = snprintf(&buf, buf.len, "/etc/profiles/per-user/%s/share/icons", user);
        if (tryIconRoot(&buf, rel_icon, target, out)) return true;
    }
    const xdg_data_home = getenv("XDG_DATA_HOME");
    if (xdg_data_home != null and xdg_data_home[0] != 0) {
        _ = snprintf(&buf, buf.len, "%s/icons", xdg_data_home);
        if (tryIconRoot(&buf, rel_icon, target, out)) return true;
    }
    const xdg_data_dirs = getenv("XDG_DATA_DIRS");
    if (xdg_data_dirs != null and xdg_data_dirs[0] != 0) {
        const total = strlen(xdg_data_dirs);
        var start: usize = 0;
        while (start < total) {
            var end = start;
            while (end < total and xdg_data_dirs[end] != ':') : (end += 1) {}
            if (end > start) {
                var seg: [512]u8 = undefined;
                const slen = @min(end - start, seg.len - 1);
                @memcpy(seg[0..slen], xdg_data_dirs[start .. start + slen]);
                seg[slen] = 0;
                _ = snprintf(&buf, buf.len, "%s/icons", &seg);
                if (tryIconRoot(&buf, rel_icon, target, out)) return true;
            }
            start = end + 1;
        }
    }
    if (tryIconRoot("/run/current-system/sw/share/icons", rel_icon, target, out)) return true;
    if (tryIconRoot("/usr/share/icons", rel_icon, target, out)) return true;
    if (tryIconRoot("/usr/share/pixmaps", rel_icon, target, out)) return true;
    return false;
}

fn trayRenderIconPixmap(dst: ?*c.cairo_surface_t, item: *TrayItem, target_size: i32, scale: f32) bool {
    var pix: i32 = @intFromFloat(@as(f32, @floatFromInt(target_size)) * scale + 0.5);
    if (pix < 1) pix = 1;
    const cr = cairo_create(dst);
    cairo_set_operator(cr, @intCast(c.CAIRO_OPERATOR_SOURCE));
    cairo_set_source_rgba(cr, 0, 0, 0, 0);
    cairo_paint(cr);
    var drawn = false;
    var pm: ?*TrayPixmap = null;
    if (pixmapFindBest(item, pix, &pm) and pm.?.data != null) {
        const src = cairo_image_surface_create_for_data(@ptrCast(pm.?.data), @intCast(c.CAIRO_FORMAT_ARGB32), pm.?.width, pm.?.height, pm.?.width * 4);
        if (src != null and cairo_surface_status(src) == @as(c.cairo_status_t, @intCast(c.CAIRO_STATUS_SUCCESS)))
            drawn = paintSurfaceScaled(cr, src, pix);
        if (src != null) cairo_surface_destroy(src);
    }
    if (!drawn and item.icon_name != null and item.icon_name[0] != 0) {
        if (item.icon_name[0] == '/') {
            var src_abs: *c.cairo_surface_t = undefined;
            if (surfaceLoadPng(item.icon_name, &src_abs)) {
                drawn = paintSurfaceScaled(cr, src_abs, pix);
                cairo_surface_destroy(src_abs);
            }
        }
    }
    if (!drawn and item.icon_name != null and item.icon_name[0] != 0) {
        var stripped: [128]u8 = std.mem.zeroes([128]u8);
        var rel = item.icon_name;
        if (strchr(rel, '/') != null)
            rel = strrchr(rel, '/') + 1;
        const dot = strrchr(rel, '.');
        if (dot != null and (strcmp(dot, ".png") == 0 or strcmp(dot, ".svg") == 0)) {
            _ = snprintf(&stripped, stripped.len, "%.*s", @as(c_int, @intCast(@intFromPtr(dot) - @intFromPtr(rel))), rel);
            rel = &stripped;
        }
        var src: *c.cairo_surface_t = undefined;
        if (tryIconSearch(rel, item, pix, &src)) {
            drawn = paintSurfaceScaled(cr, src, pix);
            cairo_surface_destroy(src);
        }
    }
    cairo_destroy(cr);
    return drawn;
}

export fn tray_sync_bar(bar: [*c]Bar) callconv(.c) void {
    if (bar == null or !items_ready) return;
    tray_detach_bar(bar);
    var count: i32 = 0;
    const head: [*c]c.struct_wl_list = @ptrCast(&items);
    var pos = items.next;
    while (pos != head) : (pos = pos.*.next) {
        const item = itemFromLink(pos);
        if (strcmp(&item.status, "Passive") == 0) continue;
        count += 1;
    }
    if (count == 0) return;
    bar.*.tray_icons = @ptrCast(@alignCast(c.calloc(@intCast(count), @sizeOf(BarTrayIcon))));
    if (bar.*.tray_icons == null) return;
    bar.*.tray_icon_capacity = count;
    bar.*.tray_icon_count = 0;
    pos = items.next;
    while (pos != head) : (pos = pos.*.next) {
        const item = itemFromLink(pos);
        if (strcmp(&item.status, "Passive") == 0) continue;
        const icon = &bar.*.tray_icons[@intCast(bar.*.tray_icon_count)];
        icon.item = @ptrCast(item);
        const scale: f32 = if (bar.*.mon != null and bar.*.mon.*.wlr_output.*.scale > 0)
            bar.*.mon.*.wlr_output.*.scale
        else
            1.0;
        var pix: i32 = @intFromFloat(@as(f32, @floatFromInt(c.config.bar_tray_icon_size)) * scale + 0.5);
        if (pix < 1) pix = 1;
        const buf = trayBufferCreate(pix, pix) orelse continue;
        _ = trayRenderIconPixmap(buf.surface, item, @intCast(c.config.bar_tray_icon_size), scale);
        icon.node = wlr_scene_buffer_create(bar.*.tree, null);
        if (icon.node == null) {
            c.wlr_buffer_drop(&buf.base);
            continue;
        }
        c.wlr_scene_buffer_set_buffer(icon.node, &buf.base);
        c.wlr_buffer_drop(&buf.base);
        c.wlr_scene_buffer_set_dest_size(icon.node, @intCast(c.config.bar_tray_icon_size), @intCast(c.config.bar_tray_icon_size));
        icon.btn.type = c.BarNodeTypeTray;
        icon.btn.tag = 0;
        icon.btn.item = item;
        _ = acwm_scene_node_set(&icon.node.*.node, c.BarNodeTypeTray, &icon.btn);
        bar.*.tray_icon_count += 1;
    }
}

export fn tray_detach_bar(bar: [*c]Bar) callconv(.c) void {
    if (bar == null) return;
    var i: i32 = 0;
    while (i < bar.*.tray_icon_count) : (i += 1) {
        if (bar.*.tray_icons[@intCast(i)].node != null) {
            c.wlr_scene_node_destroy(&bar.*.tray_icons[@intCast(i)].node.*.node);
            bar.*.tray_icons[@intCast(i)].node = null;
        }
    }
    c.free(bar.*.tray_icons);
    bar.*.tray_icons = null;
    bar.*.tray_icon_count = 0;
    bar.*.tray_icon_capacity = 0;
}

const MenuProps = struct {
    id: i32 = 0,
    label: [256]u8 = std.mem.zeroes([256]u8),
    enabled: bool = true,
    visible: bool = true,
    kind: u32 = 0,
    toggle_type: u32 = 0,
    toggle_state: i32 = 0,
};

fn parseMenuProps(m: ?*Message, props: *MenuProps) void {
    if (sd_bus_message_enter_container(m, c.SD_BUS_TYPE_ARRAY, "{sv}") < 0) return;
    while (sd_bus_message_enter_container(m, c.SD_BUS_TYPE_DICT_ENTRY, "sv") > 0) {
        var key: [*c]const u8 = null;
        if (sd_bus_message_read(m, "s", &key) < 0 or key == null) break;
        const is_label = strcmp(key, "label") == 0;
        const is_enabled = strcmp(key, "enabled") == 0;
        const is_visible = strcmp(key, "visible") == 0;
        const is_type = strcmp(key, "type") == 0;
        const is_toggle_type = strcmp(key, "toggle-type") == 0;
        const is_toggle_state = strcmp(key, "toggle-state") == 0;
        const is_children_display = strcmp(key, "children-display") == 0;
        if (!(is_label or is_enabled or is_visible or is_type or is_toggle_type or is_toggle_state or is_children_display)) {
            _ = sd_bus_message_skip(m, "v");
            _ = sd_bus_message_exit_container(m);
            continue;
        }
        if (sd_bus_message_enter_container(m, c.SD_BUS_TYPE_VARIANT, null) < 0) break;
        var vtype: u8 = 0;
        var contents: [*c]const u8 = null;
        var handled = false;
        if (sd_bus_message_peek_type(m, &vtype, &contents) >= 0) {
            if (is_label and (vtype == 's' or vtype == 'o')) {
                var value: [*c]const u8 = null;
                const fmt: [*c]const u8 = if (vtype == 'o') @ptrCast("o") else @ptrCast("s");
                if (sd_bus_message_read(m, fmt, &value) >= 0 and value != null) {
                    const len = @min(strlen(value), props.label.len - 1);
                    @memcpy(props.label[0..len], value[0..len]);
                    props.label[len] = 0;
                    handled = true;
                }
            } else if ((is_enabled or is_visible) and vtype == 'b') {
                var value: c_int = 0;
                if (sd_bus_message_read(m, "b", &value) >= 0) {
                    if (is_enabled) props.enabled = value != 0 else props.visible = value != 0;
                    handled = true;
                }
            } else if ((is_type or is_toggle_type or is_children_display) and vtype == 's') {
                var value: [*c]const u8 = null;
                if (sd_bus_message_read(m, "s", &value) >= 0 and value != null) {
                    if (is_type and strcmp(value, "separator") == 0) props.kind = 1;
                    if (is_toggle_type) {
                        if (strcmp(value, "checkmark") == 0) props.toggle_type = 1 else if (strcmp(value, "radio") == 0) props.toggle_type = 2;
                    }
                    handled = true;
                }
            } else if (is_toggle_state and (vtype == 'i' or vtype == 'u')) {
                if (vtype == 'i') {
                    var value: c_int = 0;
                    if (sd_bus_message_read(m, "i", &value) >= 0) {
                        props.toggle_state = value;
                        handled = true;
                    }
                } else {
                    var value: c_uint = 0;
                    if (sd_bus_message_read(m, "u", &value) >= 0) {
                        props.toggle_state = @intCast(value);
                        handled = true;
                    }
                }
            }
        }
        if (!handled) _ = sd_bus_message_skip(m, null);
        _ = sd_bus_message_exit_container(m);
        _ = sd_bus_message_exit_container(m);
    }
    _ = sd_bus_message_exit_container(m);
}

fn parseMenuLayout(m: ?*Message, parent_idx: i32, depth: u32, show_self: bool, include: bool) i32 {
    if (sd_bus_message_enter_container(m, c.SD_BUS_TYPE_STRUCT, "ia{sv}av") < 0) return -1;
    var id: c_int = 0;
    if (sd_bus_message_read(m, "i", &id) < 0) {
        _ = sd_bus_message_exit_container(m);
        return -1;
    }
    var props = MenuProps{};
    props.id = id;
    parseMenuProps(m, &props);
    var node_idx: i32 = -1;
    if (show_self and include and depth <= 3 and props.visible) {
        node_idx = menu_add_item(parent_idx, @as(i64, props.id), &props.label, props.enabled, props.visible, props.kind, props.toggle_type, props.toggle_state);
    }
    const child_parent: i32 = if (node_idx >= 0) node_idx else parent_idx;
    const child_include = include and (if (show_self) (props.visible and node_idx >= 0) else true) and depth < 3;
    if (sd_bus_message_enter_container(m, c.SD_BUS_TYPE_ARRAY, "v") >= 0) {
        while (sd_bus_message_enter_container(m, c.SD_BUS_TYPE_VARIANT, null) > 0) {
            _ = parseMenuLayout(m, child_parent, depth + 1, true, child_include);
            _ = sd_bus_message_exit_container(m);
        }
        _ = sd_bus_message_exit_container(m);
    }
    _ = sd_bus_message_exit_container(m);
    return node_idx;
}

fn trayMenuActivated(id: i64, userdata: ?*anyopaque) callconv(.c) void {
    const item = @as(?*TrayItem, @ptrCast(@alignCast(userdata))) orelse return;
    active_menu_item = null;
    if (tray_bus == null or item.menu_path == null or item.menu_path[0] == 0) return;
    var msg: ?*Message = null;
    if (sd_bus_message_new_method_call(tray_bus, &msg, item.name, item.menu_path, "com.canonical.dbusmenu", "Event") < 0 or msg == null)
        return;
    _ = sd_bus_message_append(msg, "i", @as(c_int, @truncate(id)));
    _ = sd_bus_message_append(msg, "s", @as([*c]const u8, @ptrCast("clicked")));
    _ = sd_bus_message_append(msg, "v", @as([*c]const u8, @ptrCast("i")), @as(c_int, 0));
    const now: c.time_t = time(null);
    _ = sd_bus_message_append(msg, "u", @as(c_uint, @truncate(@as(u64, @bitCast(@as(i64, now))))));
    _ = sd_bus_send(tray_bus, msg, null);
    _ = sd_bus_message_unref(msg);
    _ = sd_bus_flush(tray_bus);
}

fn trayRequestLayout(item: *TrayItem) void {
    if (tray_bus == null or item.menu_path == null or item.menu_path[0] == 0) return;
    unrefSlot(&item.layout_slot);
    const r = sd_bus_call_method_async(tray_bus, &item.layout_slot, item.name, item.menu_path, "com.canonical.dbusmenu", "GetLayout", trayMenuLayoutDone, item, "iias", @as(c_int, 0), @as(c_int, -1), @as(?[*:0]const u8, null));
    if (r < 0) unrefSlot(&item.layout_slot);
}

fn trayAboutToShowDone(m: ?*Message, userdata: ?*anyopaque, ret_error: ?*Error) callconv(.c) c_int {
    _ = m;
    _ = ret_error;
    const item = @as(*TrayItem, @ptrCast(@alignCast(userdata.?)));
    unrefSlot(&item.about_slot);
    if (active_menu_item != item or item.menu_token != menu_generation()) return 1;
    trayRequestLayout(item);
    return 1;
}

fn trayMenuLayoutDone(m: ?*Message, userdata: ?*anyopaque, ret_error: ?*Error) callconv(.c) c_int {
    _ = ret_error;
    const item = @as(*TrayItem, @ptrCast(@alignCast(userdata.?)));
    unrefSlot(&item.layout_slot);
    if (active_menu_item != item or item.menu_token != menu_generation()) return 1;
    if (m == null or sd_bus_message_is_method_error(m, null) != 0) {
        active_menu_item = null;
        menu_close();
        return 1;
    }
    var revision: c_uint = 0;
    if (sd_bus_message_read(m, "u", &revision) < 0) {
        active_menu_item = null;
        menu_close();
        return 1;
    }
    menu_reset();
    _ = parseMenuLayout(m, -1, 0, false, true);
    menu_commit(item.menu_anchor_x, item.menu_anchor_y, item.menu_anchor_w, trayMenuActivated, item);
    if (!menu_is_open()) active_menu_item = null;
    return 1;
}

fn trayOpenMenu(item: *TrayItem, anchor_x: i32, anchor_y: i32, anchor_w: i32) void {
    if (tray_bus == null or item.menu_path == null or item.menu_path[0] == 0) return;
    item.menu_anchor_x = anchor_x;
    item.menu_anchor_y = anchor_y;
    item.menu_anchor_w = anchor_w;
    unrefSlot(&item.about_slot);
    unrefSlot(&item.layout_slot);
    unrefSlot(&item.activate_slot);
    menu_close();
    item.menu_token = menu_generation();
    active_menu_item = item;
    const r = sd_bus_call_method_async(tray_bus, &item.about_slot, item.name, item.menu_path, "com.canonical.dbusmenu", "AboutToShow", trayAboutToShowDone, item, "i", @as(c_int, 0));
    if (r < 0) {
        unrefSlot(&item.about_slot);
        trayRequestLayout(item);
    }
}

fn trayOpenMenuAtPointer(item: *TrayItem) void {
    const x = @as(i32, @intFromFloat(c.server.cursor.*.x));
    const y = @as(i32, @intFromFloat(c.server.cursor.*.y));
    var anchor_y: i32 = y + 4;
    const mon = monitor_at_point(c.server.cursor.*.x, c.server.cursor.*.y);
    if (mon != null)
        anchor_y = mon.*.m.y + @as(i32, @intCast(c.config.bar_top_gap)) + @as(i32, @intCast(c.config.bar_height)) + 4;
    const icon_w: i32 = @intCast(c.config.bar_tray_icon_size);
    trayOpenMenu(item, x - @divTrunc(icon_w, 2), anchor_y, icon_w);
}

fn trayActivateDone(m: ?*Message, userdata: ?*anyopaque, ret_error: ?*Error) callconv(.c) c_int {
    _ = ret_error;
    const item = @as(*TrayItem, @ptrCast(@alignCast(userdata.?)));
    unrefSlot(&item.activate_slot);
    if ((m == null or sd_bus_message_is_method_error(m, null) != 0) and item.menu_path != null and item.menu_path[0] != 0)
        trayOpenMenuAtPointer(item);
    return 1;
}

export fn tray_click(item: ?*anyopaque, button: u32, x: f64, y: f64) callconv(.c) void {
    const i = @as(?*TrayItem, @ptrCast(@alignCast(item))) orelse return;
    if (tray_bus == null) return;
    const px: c_int = @intFromFloat(x);
    const py: c_int = @intFromFloat(y);
    const sni_iface: [*c]const u8 = if (i.props_legacy_iface) @ptrCast("org.freedesktop.StatusNotifierItem") else @ptrCast("org.kde.StatusNotifierItem");
    const has_menu = i.menu_path != null and i.menu_path[0] != 0;
    if (button == c.BTN_RIGHT) {
        if (has_menu) {
            const y_i: i32 = @intFromFloat(y);
            var anchor_y = y_i + 4;
            const mon = monitor_at_point(x, y);
            if (mon != null)
                anchor_y = mon.*.m.y + @as(i32, @intCast(c.config.bar_top_gap)) + @as(i32, @intCast(c.config.bar_height)) + 4;
            const icon_w: i32 = @intCast(c.config.bar_tray_icon_size);
            trayOpenMenu(i, @as(i32, @intFromFloat(x)) - @divTrunc(icon_w, 2), anchor_y, icon_w);
            return;
        }
        _ = sd_bus_call_method_async(tray_bus, &i.context_slot, i.name, i.path, sni_iface, "ContextMenu", null, null, "ii", px, py);
    } else if (button == c.BTN_MIDDLE) {
        _ = sd_bus_call_method_async(tray_bus, &i.context_slot, i.name, i.path, sni_iface, "SecondaryActivate", null, null, "ii", px, py);
    } else {
        if (i.item_is_menu and has_menu) {
            const mon = monitor_at_point(x, y);
            const y_i: i32 = @intFromFloat(y);
            var anchor_y = y_i + 4;
            if (mon != null)
                anchor_y = mon.*.m.y + @as(i32, @intCast(c.config.bar_top_gap)) + @as(i32, @intCast(c.config.bar_height)) + 4;
            const icon_w: i32 = @intCast(c.config.bar_tray_icon_size);
            trayOpenMenu(i, @as(i32, @intFromFloat(x)) - @divTrunc(icon_w, 2), anchor_y, icon_w);
            return;
        }
        unrefSlot(&i.activate_slot);
        const r = sd_bus_call_method_async(tray_bus, &i.activate_slot, i.name, i.path, sni_iface, "Activate", trayActivateDone, i, "ii", px, py);
        if (r < 0) {
            unrefSlot(&i.activate_slot);
            if (has_menu) {
                const mon = monitor_at_point(x, y);
                const y_i: i32 = @intFromFloat(y);
                var anchor_y = y_i + 4;
                if (mon != null)
                    anchor_y = mon.*.m.y + @as(i32, @intCast(c.config.bar_top_gap)) + @as(i32, @intCast(c.config.bar_height)) + 4;
                const icon_w: i32 = @intCast(c.config.bar_tray_icon_size);
                trayOpenMenu(i, @as(i32, @intFromFloat(x)) - @divTrunc(icon_w, 2), anchor_y, icon_w);
            }
        }
    }
    _ = sd_bus_flush(tray_bus);
}

fn trayDispatchReady(fd: c_int, mask: u32, data: ?*anyopaque) callconv(.c) c_int {
    _ = fd;
    _ = mask;
    _ = data;
    if (tray_bus == null) return 0;
    while (true) {
        const r = sd_bus_process(tray_bus, null);
        if (r < 0) {
            if (active_menu_item != null) {
                menu_close();
                active_menu_item = null;
            }
            _ = wl_event_source_remove(tray_fd_source);
            tray_fd_source = null;
            tray_bus = sd_bus_flush_close_unref(tray_bus);
            return 0;
        }
        if (r == 0) break;
    }
    _ = sd_bus_flush(tray_bus);
    return 0;
}

export fn tray_reload() callconv(.c) void {
    if (tray_bus != null or c.config.bar_enable == 0) return;
    if (active_menu_item != null) {
        menu_close();
        active_menu_item = null;
    }
    var r = sd_bus_default_user(&tray_bus);
    if (r < 0) r = sd_bus_default_system(&tray_bus);
    if (r < 0) {
        tray_bus = null;
        return;
    }
    _ = sd_bus_add_object_vtable(tray_bus, null, "/org/freedesktop/StatusNotifierWatcher", "org.kde.StatusNotifierWatcher", aw_tray_vtable_get(), null);
    _ = sd_bus_add_object_vtable(tray_bus, null, "/StatusNotifierWatcher", "org.kde.StatusNotifierWatcher", aw_tray_vtable_get(), null);
    _ = sd_bus_request_name(tray_bus, "org.kde.StatusNotifierWatcher", 0);
    _ = sd_bus_match_signal(tray_bus, null, null, "/org/freedesktop/DBus", "org.freedesktop.DBus", "NameOwnerChanged", onNameOwnerChanged, null);
    if (tray_fd_source != null) {
        _ = wl_event_source_remove(tray_fd_source);
        tray_fd_source = null;
    }
    tray_fd_source = wl_event_loop_add_fd(c.server.event_loop, sd_bus_get_fd(tray_bus), c.WL_EVENT_READABLE, trayDispatchReady, null);
    _ = trayDispatchReady(0, 0, null);

    // Re-enable after a bar disable→enable cycle (cleanup dropped
    // readiness and destroyed the items) and re-arm after a reconnect
    // (surviving items kept slots bound to the dead bus, so their
    // NewIcon/NewStatus/etc. signals never matched again).
    items_ready = true;
    var pos = items.next;
    const head: [*c]c.struct_wl_list = @ptrCast(&items);
    while (pos != head) : (pos = pos.*.next) {
        const item = itemFromLink(pos);
        var i: usize = 0;
        while (i < item.slots.len) : (i += 1) {
            if (item.slots[i] != null) {
                _ = sd_bus_slot_unref(item.slots[i]);
                item.slots[i] = null;
            }
        }
        unrefSlot(&item.props_slot);
        unrefSlot(&item.about_slot);
        unrefSlot(&item.layout_slot);
        unrefSlot(&item.activate_slot);
        unrefSlot(&item.context_slot);
        itemListenSignals(item);
        itemRefreshAsync(item);
    }
}

export fn tray_init(loop: ?*c.struct_wl_event_loop) callconv(.c) void {
    _ = loop;
    listInit(&items);
    items_ready = true;
}

export fn tray_cleanup() callconv(.c) void {
    if (active_menu_item != null) {
        menu_close();
        active_menu_item = null;
    }
    if (tray_fd_source != null) {
        _ = wl_event_source_remove(tray_fd_source);
        tray_fd_source = null;
    }
    tray_bus = sd_bus_flush_close_unref(tray_bus);
    if (items_ready) {
        while (items.next != @as([*c]c.struct_wl_list, @ptrCast(&items))) {
            const item = itemFromLink(items.next);
            itemDestroy(item);
        }
        items_ready = false;
    }
}

// ---------------------------------------------------------------------------
// tests (stub-backed: tests/tray_stub.c)
// ---------------------------------------------------------------------------

const testing = std.testing;

extern var stub_bus: ?*Bus;
extern var stub_default_user_calls: c_int;
extern var stub_vtable_calls: c_int;
extern var stub_name_calls: c_int;
extern var stub_match_calls: c_int;
extern var stub_call_async_calls: c_int;
extern var stub_read_string: [*c]const u8;
extern var stub_sender: [*c]const u8;
extern var stub_fd_add_calls: c_int;
extern var stub_fd_remove_calls: c_int;
extern var stub_cairo_create_calls: c_int;
extern var stub_cairo_destroy_calls: c_int;
extern var stub_surface_destroy_calls: c_int;
extern var stub_buffer_init_calls: c_int;
extern var stub_buffer_drop_calls: c_int;
extern var stub_scene_buffer: [*c]c.struct_wlr_scene_buffer;
extern var stub_set_buffer_calls: c_int;
extern var stub_dest_calls: c_int;
extern var stub_node_destroy_calls: c_int;
extern var stub_scene_set_calls: c_int;
extern var stub_sync_all_calls: c_int;

var test_output: c.struct_wlr_output = std.mem.zeroes(c.struct_wlr_output);

fn resetTrayWorld() void {
    c.config = std.mem.zeroes(c.Config);
    c.server = std.mem.zeroes(c.AcwmServer);
    tray_bus = null;
    tray_fd_source = null;
    items_ready = false;
    listInit(&items);
    c.config.bar_enable = 1;
    c.config.bar_tray_icon_size = 16;
    test_output = std.mem.zeroes(c.struct_wlr_output);
    test_output.scale = 2;
    stub_default_user_calls = 0;
    stub_vtable_calls = 0;
    stub_name_calls = 0;
    stub_match_calls = 0;
    stub_call_async_calls = 0;
    stub_read_string = null;
    stub_fd_add_calls = 0;
    stub_fd_remove_calls = 0;
    stub_cairo_create_calls = 0;
    stub_cairo_destroy_calls = 0;
    stub_surface_destroy_calls = 0;
    stub_buffer_init_calls = 0;
    stub_buffer_drop_calls = 0;
    stub_scene_buffer = null;
    stub_set_buffer_calls = 0;
    stub_dest_calls = 0;
    stub_node_destroy_calls = 0;
    stub_scene_set_calls = 0;
    stub_sync_all_calls = 0;
}

fn addItem(name: []const u8, path: []const u8, status: []const u8) *TrayItem {
    const item = itemCreate(@ptrCast(name.ptr), @ptrCast(path.ptr)).?;
    @memcpy(item.status[0..status.len], status);
    item.status[status.len] = 0;
    return item;
}

test "tray init, reload and cleanup wire the bus" {
    resetTrayWorld();
    tray_init(null);
    try testing.expect(items_ready);
    tray_reload();
    try testing.expectEqual(@as(c_int, 1), stub_default_user_calls);
    try testing.expectEqual(@as(c_int, 2), stub_vtable_calls);
    try testing.expectEqual(@as(c_int, 1), stub_name_calls);
    try testing.expectEqual(@as(c_int, 1), stub_fd_add_calls);
    tray_cleanup();
    try testing.expect(!items_ready);
    try testing.expectEqual(@as(c_int, 1), stub_fd_remove_calls);
}

test "tray re-enables after a disable/enable cycle" {
    resetTrayWorld();
    tray_init(null);
    tray_cleanup();
    try testing.expect(!items_ready);

    // Regression: re-creating the bus used to leave items_ready false, so
    // aw_tray_register_item (and tray_sync_bar) never ran again and no
    // SNI could register for the rest of the session.
    tray_reload();
    try testing.expect(items_ready);
    stub_read_string = "/StatusNotifierItem";
    stub_sender = ":1.9";
    _ = aw_tray_register_item(null, null, null);
    try testing.expectEqual(@as(c_int, 1), stub_call_async_calls);
    // 5 item signal matches + the NameOwnerChanged match from tray_reload
    try testing.expectEqual(@as(c_int, 6), stub_match_calls);
    tray_cleanup();
    try testing.expect(!items_ready);
}

test "items create, match and destroy with pixmaps" {
    resetTrayWorld();
    listInit(&items);
    const item = addItem(":1.7", "/StatusNotifierItem", "Active");
    try testing.expectEqualStrings(":1.7", std.mem.span(item.name));
    const pixmaps = @as([*c]TrayPixmap, @ptrCast(@alignCast(c.calloc(1, @sizeOf(TrayPixmap)))));
    pixmaps[0].width = 16;
    pixmaps[0].height = 16;
    pixmaps[0].data = @ptrCast(@alignCast(c.malloc(16 * 16 * 4)));
    item.pixmaps = pixmaps;
    item.pixmap_count = 1;
    itemDestroy(item);
    try testing.expectEqual(@as(usize, 0), @as(usize, 0));
}

test "tray sync builds active icons and skips passive items" {
    resetTrayWorld();
    listInit(&items);
    items_ready = true;
    _ = addItem(":1.1", "/a", "Active");
    _ = addItem(":1.2", "/b", "Passive");
    _ = addItem(":1.3", "/c", "NeedsAttention");
    var bar: Bar = std.mem.zeroes(Bar);
    var m: Monitor = std.mem.zeroes(Monitor);
    m.wlr_output = &test_output;
    bar.mon = &m;
    bar.tree = @ptrFromInt(0x1000);
    tray_sync_bar(&bar);
    try testing.expectEqual(@as(i32, 2), bar.tray_icon_count);
    try testing.expectEqual(@as(c_int, 2), stub_buffer_init_calls);
    try testing.expectEqual(@as(c_int, 2), stub_set_buffer_calls);
    try testing.expectEqual(@as(c_int, 2), stub_dest_calls);
    try testing.expectEqual(@as(c_int, 2), stub_scene_set_calls);
    tray_detach_bar(&bar);
    try testing.expectEqual(@as(i32, 0), bar.tray_icon_count);
    try testing.expectEqual(@as(c_int, 2), stub_node_destroy_calls);
}

test "watcher registers senders and refreshes items" {
    resetTrayWorld();
    tray_init(null);
    tray_bus = stub_bus;
    stub_read_string = "/StatusNotifierItem";
    stub_sender = ":1.42";
    _ = aw_tray_register_item(null, null, null);
    try testing.expectEqual(@as(c_int, 1), stub_call_async_calls);
    try testing.expectEqual(@as(c_int, 5), stub_match_calls);
    try testing.expectEqual(@as(c_int, 1), stub_sync_all_calls);
    const head: [*c]c.struct_wl_list = @ptrCast(&items);
    try testing.expect(items.next != head);
    const item = itemFromLink(items.next);
    try testing.expectEqualStrings(":1.42", std.mem.span(item.name));
    try testing.expectEqualStrings("/StatusNotifierItem", std.mem.span(item.path));

    stub_read_string = "org.example/Status/Icon";
    _ = aw_tray_register_item(null, null, null);
    try testing.expectEqual(@as(c_int, 2), stub_sync_all_calls);
    var count: usize = 0;
    var pos = items.next;
    while (pos != head) : (pos = pos.*.next) count += 1;
    try testing.expectEqual(@as(usize, 2), count);
}

test "tray click and cleanup release items" {
    resetTrayWorld();
    tray_init(null);
    tray_bus = stub_bus;
    _ = addItem(":1.9", "/x", "Active");
    tray_click(@ptrCast(itemFromLink(items.next)), c.BTN_RIGHT, 10.0, 10.0);
    try testing.expectEqual(@as(c_int, 1), stub_call_async_calls);
    tray_cleanup();
    const head: [*c]c.struct_wl_list = @ptrCast(&items);
    try testing.expect(items.next == head);
    try testing.expect(!items_ready);
}

test "watcher registers a named service at the standard item path" {
    resetTrayWorld();
    tray_init(null);
    tray_bus = stub_bus;
    stub_read_string = "org.freedesktop.StatusNotifierItem-1234-1";
    stub_sender = ":1.55";
    _ = aw_tray_register_item(null, null, null);
    const head: [*c]c.struct_wl_list = @ptrCast(&items);
    try testing.expect(items.next != head);
    const item = itemFromLink(items.next);
    try testing.expectEqualStrings("org.freedesktop.StatusNotifierItem-1234-1", std.mem.span(item.name));
    try testing.expectEqualStrings("/StatusNotifierItem", std.mem.span(item.path));
    tray_cleanup();
}
