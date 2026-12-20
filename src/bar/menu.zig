//! Native in-process menu widget (cairo/pango -> wlr_scene_buffer).
//!
//! This is the shared menu renderer for the bar, tray (com.canonical.dbusmenu),
//! dock, desktop and later the shell. It owns its own popup scene nodes under
//! the top compositor layer and handles pointer hover/click and keyboard
//! navigation directly in the compositor process.

const std = @import("std");
const c = @import("cc");

const MAX_NODES: usize = 256;
const MAX_PANELS: usize = 4;
const MAX_PANEL_ITEMS: usize = 64;
const MAX_DEPTH: usize = 4;
const MAX_LABEL: usize = 255;

const ROW_H: i32 = 28;
const SEP_H: i32 = 9;
const PAD_X: i32 = 10;
const PAD_Y: i32 = 6;
const CHECK_W: i32 = 18;
const ARROW_W: i32 = 16;
const MIN_W: i32 = 170;
const MENU_EDGE: i32 = 6;
const DRM_FORMAT_ARGB8888: u32 = 0x34325241; // fourcc 'AR24'
const PANGO_SCALE: i32 = 1024;
const PANGO_ELLIPSIZE_END: c_int = 3;

const XKB_KEY_Escape: u32 = 0xff1b;
const XKB_KEY_Return: u32 = 0xff0d;
const XKB_KEY_KP_Enter: u32 = 0xff8d;
const XKB_KEY_Up: u32 = 0xff52;
const XKB_KEY_Down: u32 = 0xff54;
const XKB_KEY_Left: u32 = 0xff51;
const XKB_KEY_Right: u32 = 0xff53;

const ActivateCallback = ?*const fn (id: i64, userdata: ?*anyopaque) callconv(.c) void;

const MenuBuffer = extern struct {
    base: c.struct_wlr_buffer,
    surface: ?*c.cairo_surface_t,
};

extern fn calloc(nmemb: usize, size: usize) ?*anyopaque;
extern fn free(ptr: ?*anyopaque) void;
extern fn strlen(s: [*c]const u8) usize;

extern fn wlr_buffer_init(buffer: *c.struct_wlr_buffer, impl: [*c]const c.struct_wlr_buffer_impl, width: c_int, height: c_int) void;
extern fn wlr_buffer_drop(buffer: *c.struct_wlr_buffer) void;
extern fn wlr_scene_buffer_create(parent: [*c]c.struct_wlr_scene_tree, buffer: ?*c.struct_wlr_buffer) [*c]c.struct_wlr_scene_buffer;
extern fn wlr_scene_buffer_set_buffer(node: [*c]c.struct_wlr_scene_buffer, buffer: ?*c.struct_wlr_buffer) void;
extern fn wlr_scene_buffer_set_dest_size(node: [*c]c.struct_wlr_scene_buffer, width: c_int, height: c_int) void;
extern fn wlr_scene_tree_create(parent: [*c]c.struct_wlr_scene_tree) [*c]c.struct_wlr_scene_tree;
extern fn wlr_scene_node_set_position(node: [*c]c.struct_wlr_scene_node, x: c_int, y: c_int) void;
extern fn wlr_scene_node_set_enabled(node: [*c]c.struct_wlr_scene_node, enabled: bool) void;
extern fn wlr_scene_node_destroy(node: [*c]c.struct_wlr_scene_node) void;

extern fn cairo_image_surface_create(format: c.cairo_format_t, width: c_int, height: c_int) ?*c.cairo_surface_t;
extern fn cairo_image_surface_get_data(surface: ?*c.cairo_surface_t) [*c]u8;
extern fn cairo_image_surface_get_stride(surface: ?*c.cairo_surface_t) c_int;
extern fn cairo_surface_destroy(surface: ?*c.cairo_surface_t) void;
extern fn cairo_surface_flush(surface: ?*c.cairo_surface_t) void;
extern fn cairo_surface_status(surface: ?*c.cairo_surface_t) c.cairo_status_t;
extern fn cairo_create(target: ?*c.cairo_surface_t) ?*c.cairo_t;
extern fn cairo_destroy(cr: ?*c.cairo_t) void;
extern fn cairo_save(cr: ?*c.cairo_t) void;
extern fn cairo_restore(cr: ?*c.cairo_t) void;
extern fn cairo_scale(cr: ?*c.cairo_t, sx: f64, sy: f64) void;
extern fn cairo_translate(cr: ?*c.cairo_t, tx: f64, ty: f64) void;
extern fn cairo_set_operator(cr: ?*c.cairo_t, op: c.cairo_operator_t) void;
extern fn cairo_set_source_rgba(cr: ?*c.cairo_t, r: f64, g: f64, b: f64, a: f64) void;
extern fn cairo_set_source_rgb(cr: ?*c.cairo_t, r: f64, g: f64, b: f64) void;
extern fn cairo_paint(cr: ?*c.cairo_t) void;
extern fn cairo_rectangle(cr: ?*c.cairo_t, x: f64, y: f64, w: f64, h: f64) void;
extern fn cairo_fill(cr: ?*c.cairo_t) void;
extern fn cairo_stroke(cr: ?*c.cairo_t) void;
extern fn cairo_move_to(cr: ?*c.cairo_t, x: f64, y: f64) void;
extern fn cairo_line_to(cr: ?*c.cairo_t, x: f64, y: f64) void;
extern fn cairo_arc(cr: ?*c.cairo_t, xc: f64, yc: f64, r: f64, a1: f64, a2: f64) void;
extern fn cairo_arc_negative(cr: ?*c.cairo_t, xc: f64, yc: f64, r: f64, a1: f64, a2: f64) void;
extern fn cairo_new_path(cr: ?*c.cairo_t) void;
extern fn cairo_close_path(cr: ?*c.cairo_t) void;
extern fn cairo_set_line_width(cr: ?*c.cairo_t, w: f64) void;
extern fn cairo_set_line_cap(cr: ?*c.cairo_t, cap: c_int) void;

extern fn pango_font_description_from_string(str: [*c]const u8) ?*c.PangoFontDescription;
extern fn pango_font_description_free(desc: ?*c.PangoFontDescription) void;
extern fn pango_cairo_create_layout(cr: ?*c.cairo_t) ?*c.PangoLayout;
extern fn pango_layout_set_font_description(layout: ?*c.PangoLayout, desc: ?*c.PangoFontDescription) void;
extern fn pango_layout_set_text(layout: ?*c.PangoLayout, text: [*c]const u8, length: c_int) void;
extern fn pango_layout_set_single_paragraph_mode(layout: ?*c.PangoLayout, setting: c_int) void;
extern fn pango_layout_set_width(layout: ?*c.PangoLayout, width: c_int) void;
extern fn pango_layout_set_ellipsize(layout: ?*c.PangoLayout, ellipsize: c_int) void;
extern fn pango_layout_get_pixel_size(layout: ?*c.PangoLayout, width: [*c]c_int, height: [*c]c_int) void;
extern fn pango_cairo_show_layout(cr: ?*c.cairo_t, layout: ?*c.PangoLayout) void;
extern fn g_object_unref(obj: ?*anyopaque) void;

extern fn monitor_at_point(x: f64, y: f64) callconv(.c) [*c]c.Monitor;

const Node = struct {
    id: i64 = 0,
    parent: i32 = -1,
    label: [256]u8 = std.mem.zeroes([256]u8),
    enabled: bool = true,
    visible: bool = true,
    kind: u32 = 0,
    toggle_type: u32 = 0,
    toggle_state: i32 = 0,
};

const Panel = struct {
    active: bool = false,
    parent_node: i32 = -1,
    x: i32 = 0,
    y: i32 = 0,
    w: i32 = 0,
    h: i32 = 0,
    items: [MAX_PANEL_ITEMS]u16 = undefined,
    row_y: [MAX_PANEL_ITEMS]i32 = undefined,
    row_h: [MAX_PANEL_ITEMS]i32 = undefined,
    item_count: usize = 0,
    selected: i32 = -1,
    tree: [*c]c.struct_wlr_scene_tree = null,
    node: [*c]c.struct_wlr_scene_buffer = null,
};

var nodes: [MAX_NODES]Node = undefined;
var node_count: usize = 0;
var panels: [MAX_PANELS]Panel = std.mem.zeroes([MAX_PANELS]Panel);
var panel_count: usize = 0;
var open: bool = false;
var callback: ActivateCallback = null;
var cb_userdata: ?*anyopaque = null;
var generation: u64 = 0;
var anchor_x_global: i32 = 0;
var anchor_y_global: i32 = 0;
var anchor_w_global: i32 = 0;

fn nodeLabelPtr(n: *const Node) [*c]const u8 {
    return @ptrCast(&n.label);
}

fn cleanLabel(src: [*c]const u8, out: *[256]u8) [*c]const u8 {
    @memset(out, 0);
    if (src == null) return @ptrCast(out);
    const len = strlen(src);
    var i: usize = 0;
    var o: usize = 0;
    while (i < len and o + 1 < out.len) {
        const ch = src[i];
        if (ch == '_') {
            if (i + 1 < len and src[i + 1] == '_') {
                out[o] = '_';
                o += 1;
                i += 2;
                continue;
            }
            i += 1;
            continue;
        }
        out[o] = ch;
        o += 1;
        i += 1;
    }
    out[o] = 0;
    return @ptrCast(out);
}

fn fontString() [*c]const u8 {
    const f = c.config.bardata.font_desc;
    if (f != null and f[0] != 0) return @ptrCast(f);
    return @ptrCast("monospace 11");
}

fn measureText(text: [*c]const u8, out_w: *i32, out_h: *i32) void {
    out_w.* = 0;
    out_h.* = 0;
    if (text == null or text[0] == 0) return;
    const surface = cairo_image_surface_create(@intCast(c.CAIRO_FORMAT_ARGB32), 1, 1);
    if (surface == null) return;
    defer cairo_surface_destroy(surface);
    const cr = cairo_create(surface);
    if (cr == null) return;
    defer cairo_destroy(cr);
    const layout = pango_cairo_create_layout(cr) orelse return;
    defer g_object_unref(@ptrCast(layout));
    const desc = pango_font_description_from_string(fontString()) orelse return;
    defer pango_font_description_free(desc);
    pango_layout_set_font_description(layout, desc);
    pango_layout_set_single_paragraph_mode(layout, 1);
    pango_layout_set_text(layout, text, -1);
    var w: c_int = 0;
    var h: c_int = 0;
    pango_layout_get_pixel_size(layout, &w, &h);
    out_w.* = @intCast(@max(w, 0));
    out_h.* = @intCast(@max(h, 0));
}

fn nodeHasChildren(idx: usize, include: bool) bool {
    var i: usize = 0;
    while (i < node_count) : (i += 1) {
        if (nodes[i].parent == @as(i32, @intCast(idx)) and (include or nodes[i].visible)) {
            if (nodes[i].kind == 0) return true;
        }
    }
    return false;
}

fn drawText(cr: ?*c.cairo_t, text: [*c]const u8, x: f64, y: f64, max_w: i32) void {
    const layout = pango_cairo_create_layout(cr) orelse return;
    defer g_object_unref(@ptrCast(layout));
    const desc = pango_font_description_from_string(fontString()) orelse return;
    defer pango_font_description_free(desc);
    pango_layout_set_font_description(layout, desc);
    pango_layout_set_single_paragraph_mode(layout, 1);
    if (max_w > 0) {
        pango_layout_set_width(layout, max_w * PANGO_SCALE);
        pango_layout_set_ellipsize(layout, PANGO_ELLIPSIZE_END);
    }
    pango_layout_set_text(layout, text, -1);
    cairo_move_to(cr, x, y);
    pango_cairo_show_layout(cr, layout);
}

fn roundedRect(cr: ?*c.cairo_t, x: f64, y: f64, w: f64, h: f64, r_in: f64) void {
    var r = r_in;
    if (r < 0) r = 0;
    const lim = @min(w, h) / 2.0;
    if (r > lim) r = lim;
    const pi = std.math.pi;
    cairo_new_path(cr);
    cairo_arc(cr, x + w - r, y + r, r, -pi / 2.0, 0);
    cairo_arc(cr, x + w - r, y + h - r, r, 0, pi / 2.0);
    cairo_arc(cr, x + r, y + h - r, r, pi / 2.0, pi);
    cairo_arc(cr, x + r, y + r, r, pi, 3.0 * pi / 2.0);
    cairo_close_path(cr);
}

fn setColor(cr: ?*c.cairo_t, col: [4]f32) void {
    cairo_set_source_rgba(cr, col[0], col[1], col[2], col[3]);
}

fn panelBg() [4]f32 {
    var col = c.config.bar_bg_color;
    if (col[3] < 0.01) col = .{ 0.10, 0.11, 0.14, 0.96 };
    if (col[3] < 0.92) col[3] = 0.94;
    return col;
}

fn panelFg() [4]f32 {
    const col = c.config.bardata.fg_color;
    if (col[0] == 0 and col[1] == 0 and col[2] == 0 and col[3] == 0)
        return .{ 0.86, 0.88, 0.92, 1.0 };
    return col;
}

fn panelAccentBg() [4]f32 {
    const col = c.config.bardata.focus_bg_color;
    if (col[0] == 0 and col[1] == 0 and col[2] == 0 and col[3] == 0)
        return .{ 0.35, 0.55, 0.90, 0.95 };
    return col;
}

fn panelAccentFg() [4]f32 {
    const col = c.config.bardata.focus_fg_color;
    if (col[0] == 0 and col[1] == 0 and col[2] == 0 and col[3] == 0)
        return .{ 0.08, 0.09, 0.12, 1.0 };
    return col;
}

fn panelBorder() [4]f32 {
    var col = c.config.bardata.border_color;
    if (col[0] == 0 and col[1] == 0 and col[2] == 0 and col[3] == 0)
        col = .{ 0.45, 0.48, 0.55, 0.55 };
    if (col[3] < 0.25) col[3] = 0.35;
    return col;
}

fn bufferFromBase(base: [*c]c.struct_wlr_buffer) *MenuBuffer {
    return @ptrFromInt(@intFromPtr(base) - @offsetOf(MenuBuffer, "base"));
}

fn bufferDestroy(buffer: [*c]c.struct_wlr_buffer) callconv(.c) void {
    const buf = bufferFromBase(buffer);
    if (buf.surface != null) cairo_surface_destroy(buf.surface);
    free(buf);
}

fn bufferBegin(buffer: [*c]c.struct_wlr_buffer, flags: u32, data: [*c]?*anyopaque, format: [*c]u32, stride: [*c]usize) callconv(.c) bool {
    if ((flags & c.WLR_BUFFER_DATA_PTR_ACCESS_WRITE) != 0) return false;
    const buf = bufferFromBase(buffer);
    if (buf.surface == null) return false;
    data[0] = @ptrCast(cairo_image_surface_get_data(buf.surface));
    format[0] = DRM_FORMAT_ARGB8888;
    stride[0] = @intCast(cairo_image_surface_get_stride(buf.surface));
    return true;
}

fn bufferEnd(buffer: [*c]c.struct_wlr_buffer) callconv(.c) void {
    _ = buffer;
}

var menu_buffer_impl: c.struct_wlr_buffer_impl = .{
    .destroy = bufferDestroy,
    .begin_data_ptr_access = bufferBegin,
    .end_data_ptr_access = bufferEnd,
};

fn bufferCreate(pixel_w: i32, pixel_h: i32) ?*MenuBuffer {
    const w: u32 = @intCast(@max(pixel_w, 1));
    const h: u32 = @intCast(@max(pixel_h, 1));
    const surface = cairo_image_surface_create(@intCast(c.CAIRO_FORMAT_ARGB32), @intCast(w), @intCast(h));
    if (surface == null or cairo_surface_status(surface) != @as(c.cairo_status_t, @intCast(c.CAIRO_STATUS_SUCCESS))) {
        cairo_surface_destroy(surface);
        return null;
    }
    const raw = calloc(1, @sizeOf(MenuBuffer)) orelse {
        cairo_surface_destroy(surface);
        return null;
    };
    const buf: *MenuBuffer = @ptrCast(@alignCast(raw));
    wlr_buffer_init(&buf.base, &menu_buffer_impl, @intCast(w), @intCast(h));
    buf.surface = surface;
    return buf;
}

fn destroyPanel(idx: usize) void {
    const p = &panels[idx];
    if (p.tree != null) {
        wlr_scene_node_destroy(&p.tree.*.node);
        p.tree = null;
        p.node = null;
    }
    p.active = false;
    p.item_count = 0;
    p.selected = -1;
}

fn destroyPanelsFrom(first: usize) void {
    var i = first;
    while (i < panel_count) : (i += 1) destroyPanel(i);
    if (first < panel_count) panel_count = first;
}

fn monitorBounds(x: i32, y: i32, mx: *i32, my: *i32, mw: *i32, mh: *i32) void {
    mx.* = 0;
    my.* = 0;
    mw.* = 1920;
    mh.* = 1080;
    const mon = monitor_at_point(@floatFromInt(x), @floatFromInt(y));
    if (mon != null) {
        const box = mon.*.m;
        if (box.width > 0 and box.height > 0) {
            mx.* = box.x;
            my.* = box.y;
            mw.* = box.width;
            mh.* = box.height;
        }
    }
}

fn placeRootPanel(idx: usize) void {
    const p = &panels[idx];
    var mx: i32 = 0;
    var my: i32 = 0;
    var mw: i32 = 0;
    var mh: i32 = 0;
    monitorBounds(anchor_x_global, anchor_y_global, &mx, &my, &mw, &mh);
    var x = anchor_x_global;
    var y = anchor_y_global;
    if (x + p.w > mx + mw - MENU_EDGE) x = mx + mw - p.w - MENU_EDGE;
    if (x < mx + MENU_EDGE) x = mx + MENU_EDGE;
    if (y + p.h > my + mh - MENU_EDGE) y = my + mh - p.h - MENU_EDGE;
    if (y < my + MENU_EDGE) y = my + MENU_EDGE;
    p.x = x;
    p.y = y;
}

fn placeSubmenu(idx: usize, parent_idx: usize) void {
    const p = &panels[idx];
    const par = &panels[parent_idx];
    var mx: i32 = 0;
    var my: i32 = 0;
    var mw: i32 = 0;
    var mh: i32 = 0;
    monitorBounds(par.x, par.y, &mx, &my, &mw, &mh);
    var x = par.x + par.w + 2;
    if (x + p.w > mx + mw - MENU_EDGE) x = par.x - p.w - 2;
    if (x < mx + MENU_EDGE) x = mx + MENU_EDGE;
    var y = par.y - PAD_Y;
    if (par.selected >= 0 and @as(usize, @intCast(par.selected)) < par.item_count)
        y = par.y + par.row_y[@intCast(par.selected)] - PAD_Y;
    if (y + p.h > my + mh - MENU_EDGE) y = my + mh - p.h - MENU_EDGE;
    if (y < my + MENU_EDGE) y = my + MENU_EDGE;
    p.x = x;
    p.y = y;
}

fn drawCheck(cr: ?*c.cairo_t, kind: u32, state: i32, x: f64, y: f64, fg: [4]f32) void {
    if (kind == 0) return;
    const cx = x + 8.0;
    const cy = y + 8.0;
    setColor(cr, fg);
    cairo_set_line_width(cr, 1.5);
    if (kind == 2) {
        cairo_new_path(cr);
        cairo_arc(cr, cx, cy, 5.0, 0, 2.0 * std.math.pi);
        cairo_stroke(cr);
        if (state == 1) {
            cairo_new_path(cr);
            cairo_arc(cr, cx, cy, 2.5, 0, 2.0 * std.math.pi);
            cairo_fill(cr);
        }
        return;
    }
    cairo_new_path(cr);
    cairo_rectangle(cr, x + 2.0, y + 2.0, 12.0, 12.0);
    cairo_stroke(cr);
    if (state == 1) {
        cairo_new_path(cr);
        cairo_move_to(cr, x + 4.5, y + 8.0);
        cairo_line_to(cr, x + 7.5, y + 11.0);
        cairo_line_to(cr, x + 12.5, y + 4.5);
        cairo_stroke(cr);
    }
}

fn drawArrow(cr: ?*c.cairo_t, x: f64, y: f64, fg: [4]f32) void {
    setColor(cr, fg);
    cairo_set_line_width(cr, 1.5);
    cairo_set_line_cap(cr, @intCast(c.CAIRO_LINE_CAP_ROUND));
    cairo_new_path(cr);
    cairo_move_to(cr, x, y + 3.0);
    cairo_line_to(cr, x + 4.0, y + 7.0);
    cairo_line_to(cr, x, y + 11.0);
    cairo_stroke(cr);
}

fn renderPanel(idx: usize) bool {
    const p = &panels[idx];
    if (!p.active or p.item_count == 0) return false;
    const scale: f32 = blk: {
        // Use the monitor scale of the panel's output.
        const mon = monitor_at_point(@floatFromInt(p.x + 1), @floatFromInt(p.y + 1));
        if (mon != null and mon.*.wlr_output != null and mon.*.wlr_output.*.scale > 0)
            break :blk mon.*.wlr_output.*.scale;
        break :blk 1.0;
    };
    const pixel_w: i32 = @max(1, @as(i32, @intFromFloat(@as(f64, @floatFromInt(p.w)) * scale + 0.5)));
    const pixel_h: i32 = @max(1, @as(i32, @intFromFloat(@as(f64, @floatFromInt(p.h)) * scale + 0.5)));

    if (p.node == null) {
        if (c.server.layers[c.LyrBar] == null) return false;
        p.tree = wlr_scene_tree_create(c.server.layers[c.LyrBar]);
        if (p.tree == null) return false;
        p.node = wlr_scene_buffer_create(p.tree, null);
        if (p.node == null) {
            wlr_scene_node_destroy(&p.tree.*.node);
            p.tree = null;
            return false;
        }
    }

    const buf = bufferCreate(pixel_w, pixel_h) orelse return false;
    const cr = cairo_create(buf.surface);
    if (cr == null) {
        wlr_buffer_drop(&buf.base);
        return false;
    }
    cairo_set_operator(cr, c.CAIRO_OPERATOR_SOURCE);
    cairo_set_source_rgba(cr, 0, 0, 0, 0);
    cairo_paint(cr);
    cairo_set_operator(cr, c.CAIRO_OPERATOR_OVER);
    cairo_scale(cr, scale, scale);

    const w_f: f64 = @floatFromInt(p.w);
    const h_f: f64 = @floatFromInt(p.h);
    const bg = panelBg();
    roundedRect(cr, 0.5, 0.5, w_f - 1.0, h_f - 1.0, 8.0);
    setColor(cr, bg);
    cairo_fill(cr);
    roundedRect(cr, 0.5, 0.5, w_f - 1.0, h_f - 1.0, 8.0);
    setColor(cr, panelBorder());
    cairo_set_line_width(cr, 1.0);
    cairo_stroke(cr);

    const fg = panelFg();
    const accent_bg = panelAccentBg();
    const accent_fg = panelAccentFg();
    const border = panelBorder();
    var ii: usize = 0;
    while (ii < p.item_count) : (ii += 1) {
        const node_idx: usize = p.items[ii];
        const n = &nodes[node_idx];
        const ry: f64 = @floatFromInt(p.row_y[ii]);
        const rh: f64 = @floatFromInt(p.row_h[ii]);
        if (n.kind == 1) {
            setColor(cr, border);
            cairo_set_line_width(cr, 1.0);
            cairo_new_path(cr);
            cairo_move_to(cr, @floatFromInt(PAD_X), ry + rh / 2.0);
            cairo_line_to(cr, w_f - @as(f64, @floatFromInt(PAD_X)), ry + rh / 2.0);
            cairo_stroke(cr);
            continue;
        }
        const selected = p.selected == @as(i32, @intCast(ii));
        if (selected) {
            roundedRect(cr, @floatFromInt(PAD_X - 4), ry + 1.0, w_f - @as(f64, @floatFromInt(2 * (PAD_X - 4))), rh - 2.0, 5.0);
            setColor(cr, accent_bg);
            cairo_fill(cr);
        }
        const text_col = if (!n.enabled) blk: {
            var dim = fg;
            dim[3] *= 0.45;
            break :blk dim;
        } else if (selected) accent_fg else fg;
        var tx: f64 = @floatFromInt(PAD_X);
        if (n.toggle_type != 0) {
            drawCheck(cr, n.toggle_type, n.toggle_state, tx, ry + (rh - 16.0) / 2.0, text_col);
            tx += @floatFromInt(CHECK_W);
        }
        var clean_buf: [256]u8 = undefined;
        const label = cleanLabel(nodeLabelPtr(n), &clean_buf);
        var tw: i32 = 0;
        var th: i32 = 0;
        measureText(label, &tw, &th);
        const has_children = nodeHasChildren(node_idx, true);
        var max_text_w: i32 = p.w - @as(i32, @intFromFloat(tx)) - PAD_X - (if (has_children) ARROW_W else 0);
        if (max_text_w < 10) max_text_w = 10;
        setColor(cr, text_col);
        drawText(cr, label, tx, ry + (rh - @as(f64, @floatFromInt(th))) / 2.0, max_text_w);
        if (has_children) {
            const ax = w_f - @as(f64, @floatFromInt(PAD_X)) - 6.0;
            drawArrow(cr, ax, ry + (rh - 14.0) / 2.0, text_col);
        }
    }

    cairo_surface_flush(buf.surface);
    cairo_destroy(cr);
    wlr_scene_buffer_set_buffer(p.node, &buf.base);
    wlr_scene_buffer_set_dest_size(p.node, p.w, p.h);
    wlr_scene_node_set_position(&p.tree.*.node, p.x, p.y);
    wlr_scene_node_set_enabled(&p.tree.*.node, true);
    wlr_buffer_drop(&buf.base);
    return true;
}

fn buildPanel(idx: usize, parent_node: i32) bool {
    if (idx >= MAX_PANELS) return false;
    destroyPanel(idx);
    const p = &panels[idx];
    p.active = true;
    p.parent_node = parent_node;
    p.selected = -1;
    p.item_count = 0;
    var max_label_w: i32 = 0;
    var total_h: i32 = PAD_Y;
    var has_check = false;
    var has_arrow = false;
    var i: usize = 0;
    while (i < node_count and p.item_count < MAX_PANEL_ITEMS) : (i += 1) {
        if (nodes[i].parent != parent_node or !nodes[i].visible) continue;
        const slot = p.item_count;
        p.items[slot] = @intCast(i);
        p.row_y[slot] = total_h;
        if (nodes[i].kind == 1) {
            p.row_h[slot] = SEP_H;
            total_h += SEP_H;
        } else {
            var clean_buf: [256]u8 = undefined;
            const label = cleanLabel(nodeLabelPtr(&nodes[i]), &clean_buf);
            var tw: i32 = 0;
            var th: i32 = 0;
            measureText(label, &tw, &th);
            if (tw > max_label_w) max_label_w = tw;
            var rh = ROW_H;
            if (th + 10 > rh) rh = th + 10;
            p.row_h[slot] = rh;
            total_h += rh;
            if (nodes[i].toggle_type != 0) has_check = true;
            if (nodeHasChildren(i, true)) has_arrow = true;
        }
        p.item_count += 1;
    }
    if (p.item_count == 0) {
        p.active = false;
        return false;
    }
    total_h += PAD_Y;
    var w: i32 = MIN_W;
    const needed = PAD_X * 2 + max_label_w + (if (has_check) CHECK_W else 0) + (if (has_arrow) ARROW_W else 0);
    if (needed > w) w = needed;
    if (w > 640) w = 640;
    p.w = w;
    p.h = total_h;
    return true;
}

fn findPanelAt(x: f64, y: f64) ?usize {
    var i = panel_count;
    while (i > 0) {
        i -= 1;
        const p = &panels[i];
        if (!p.active) continue;
        if (x >= @as(f64, @floatFromInt(p.x)) and x < @as(f64, @floatFromInt(p.x + p.w)) and
            y >= @as(f64, @floatFromInt(p.y)) and y < @as(f64, @floatFromInt(p.y + p.h)))
            return i;
    }
    return null;
}

fn findItemAt(p: *const Panel, y: f64) ?usize {
    const local_y = y - @as(f64, @floatFromInt(p.y));
    var i: usize = 0;
    while (i < p.item_count) : (i += 1) {
        const ry: f64 = @floatFromInt(p.row_y[i]);
        const rh: f64 = @floatFromInt(p.row_h[i]);
        if (local_y >= ry and local_y < ry + rh) return i;
    }
    return null;
}

fn openSubmenu(panel_idx: usize, item_idx: usize) bool {
    const p = &panels[panel_idx];
    if (item_idx >= p.item_count) return false;
    const node_idx: usize = p.items[item_idx];
    if (nodes[node_idx].kind != 0 or !nodeHasChildren(node_idx, true)) return false;
    p.selected = @intCast(item_idx);
    const next = panel_idx + 1;
    if (next >= MAX_PANELS) return false;
    destroyPanelsFrom(next);
    if (!buildPanel(next, @intCast(node_idx))) {
        _ = renderPanel(panel_idx);
        return false;
    }
    panel_count = next + 1;
    placeSubmenu(next, panel_idx);
    _ = renderPanel(next);
    _ = renderPanel(panel_idx);
    return true;
}

fn activateItem(panel_idx: usize, item_idx: usize) void {
    const p = &panels[panel_idx];
    if (item_idx >= p.item_count) return;
    const node_idx: usize = p.items[item_idx];
    const n = &nodes[node_idx];
    if (n.kind != 0 or !n.enabled) return;
    if (nodeHasChildren(node_idx, true)) {
        _ = openSubmenu(panel_idx, item_idx);
        return;
    }
    const id = n.id;
    const cb = callback;
    const ud = cb_userdata;
    menu_close();
    if (cb != null) cb.?(id, ud);
}

fn destroyAllPanels() void {
    var i: usize = 0;
    while (i < MAX_PANELS) : (i += 1) destroyPanel(i);
    panel_count = 0;
    open = false;
    generation +%= 1;
}

export fn menu_generation() callconv(.c) u64 {
    return generation;
}

export fn menu_reset() callconv(.c) void {
    destroyAllPanels();
    node_count = 0;
    callback = null;
    cb_userdata = null;
}

export fn menu_add_item(
    parent: i32,
    id: i64,
    label: [*c]const u8,
    enabled: bool,
    visible: bool,
    kind: u32,
    toggle_type: u32,
    toggle_state: i32,
) callconv(.c) i32 {
    if (!visible) return -1;
    if (node_count >= MAX_NODES) return -1;
    if (parent >= 0 and @as(usize, @intCast(parent)) >= node_count) return -1;
    const idx = node_count;
    node_count += 1;
    const n = &nodes[idx];
    n.* = .{};
    n.id = id;
    n.parent = parent;
    n.enabled = enabled;
    n.visible = visible;
    n.kind = kind;
    n.toggle_type = toggle_type;
    n.toggle_state = toggle_state;
    if (label != null) {
        const len = @min(strlen(label), MAX_LABEL);
        @memcpy(n.label[0..len], label[0..len]);
        n.label[len] = 0;
    } else {
        n.label[0] = 0;
    }
    return @intCast(idx);
}

export fn menu_is_open() callconv(.c) bool {
    return open;
}

export fn menu_close() callconv(.c) void {
    destroyAllPanels();
    callback = null;
    cb_userdata = null;
}

export fn menu_cleanup() callconv(.c) void {
    destroyAllPanels();
    node_count = 0;
    callback = null;
    cb_userdata = null;
}

export fn menu_commit(
    anchor_x: i32,
    anchor_y: i32,
    anchor_w: i32,
    cb: ActivateCallback,
    userdata: ?*anyopaque,
) callconv(.c) void {
    destroyAllPanels();
    callback = cb;
    cb_userdata = userdata;
    anchor_x_global = anchor_x;
    anchor_y_global = anchor_y;
    anchor_w_global = anchor_w;
    if (node_count == 0) return;
    if (!buildPanel(0, -1)) return;
    panel_count = 1;
    placeRootPanel(0);
    if (!renderPanel(0)) {
        destroyAllPanels();
        return;
    }
    open = true;
}

export fn menu_handle_motion(x: f64, y: f64) callconv(.c) bool {
    if (!open) return false;
    var changed = false;
    if (findPanelAt(x, y)) |pi| {
        if (pi + 1 < panel_count) {
            const p = &panels[pi];
            const hovered = findItemAt(p, y);
            if (hovered == null or p.selected != @as(i32, @intCast(hovered.?))) {
                destroyPanelsFrom(pi + 1);
                changed = true;
            }
        }
        const p = &panels[pi];
        const hovered = findItemAt(p, y);
        const sel: i32 = if (hovered) |hi| blk: {
            const n = &nodes[p.items[hi]];
            if (n.kind != 0 or !n.enabled) break :blk -1;
            break :blk @intCast(hi);
        } else -1;
        if (p.selected != sel) {
            p.selected = sel;
            changed = true;
        }
        if (changed) {
            if (sel >= 0 and openSubmenu(pi, @intCast(sel))) {
                // openSubmenu repaints both panels.
            } else {
                _ = renderPanel(pi);
            }
        }
    } else {
        var i: usize = 0;
        while (i < panel_count) : (i += 1) {
            if (panels[i].selected != -1) {
                panels[i].selected = -1;
                _ = renderPanel(i);
            }
        }
    }
    return true;
}

export fn menu_handle_button(x: f64, y: f64, button: u32) callconv(.c) bool {
    if (!open) return false;
    const pi = findPanelAt(x, y) orelse {
        menu_close();
        return true;
    };
    if (button != c.BTN_LEFT) {
        menu_close();
        return true;
    }
    const p = &panels[pi];
    if (findItemAt(p, y)) |ii| {
        activateItem(pi, ii);
    }
    return true;
}

export fn menu_handle_key(sym: u32) callconv(.c) bool {
    if (!open) return false;
    if (sym == XKB_KEY_Escape) {
        menu_close();
        return true;
    }
    if (panel_count == 0) return false;
    const pi = panel_count - 1;
    const p = &panels[pi];
    if (sym == XKB_KEY_Down or sym == XKB_KEY_Up) {
        if (p.item_count == 0) return true;
        var start: i32 = p.selected;
        const dir: i32 = if (sym == XKB_KEY_Down) 1 else -1;
        var tries: usize = 0;
        var found = false;
        while (tries < p.item_count) : (tries += 1) {
            if (start < 0) {
                start = if (dir > 0) 0 else @as(i32, @intCast(p.item_count)) - 1;
            } else {
                start += dir;
                if (start >= @as(i32, @intCast(p.item_count))) start = 0;
                if (start < 0) start = @as(i32, @intCast(p.item_count)) - 1;
            }
            const n = &nodes[p.items[@as(usize, @intCast(start))]];
            if (n.kind == 0 and n.enabled) {
                found = true;
                break;
            }
        }
        if (found and p.selected != start) {
            p.selected = start;
            _ = renderPanel(pi);
        }
        return true;
    }
    if (sym == XKB_KEY_Return or sym == XKB_KEY_KP_Enter) {
        if (p.selected >= 0)
            activateItem(pi, @intCast(p.selected));
        return true;
    }
    if (sym == XKB_KEY_Right) {
        if (p.selected >= 0)
            _ = openSubmenu(pi, @intCast(p.selected));
        return true;
    }
    if (sym == XKB_KEY_Left) {
        if (pi > 0) {
            destroyPanelsFrom(pi);
            const parent = &panels[pi - 1];
            if (parent.selected >= 0) {
                const parent_node = parent.items[@intCast(parent.selected)];
                if (nodeHasChildren(parent_node, true))
                    _ = openSubmenu(pi - 1, @intCast(parent.selected));
            }
            _ = renderPanel(pi - 1);
        } else {
            menu_close();
        }
        return true;
    }
    return false;
}
