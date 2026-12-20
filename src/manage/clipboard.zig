//! Built-in clipboard and primary-selection persistence.
//!
//! Wayland selection ownership lives in the client's data source, so closing
//! the copying client normally clears the clipboard. This module snapshots the
//! offered MIME payloads into compositor memory as soon as a selection is set,
//! then replaces the client source with an owned in-memory source that serves
//! the cached bytes until a newer selection supersedes it.

const std = @import("std");
const c = @import("cc");

const alloc = std.heap.c_allocator;

const MAX_MIME_TYPES: usize = 32;
const MAX_CAPTURE_BYTES: usize = 128 * 1024 * 1024;
const CAPTURE_IDLE_TIMEOUT_MS: c_int = 2000;

extern "c" fn fcntl(fd: c_int, cmd: c_int, ...) c_int;
extern "c" fn close(fd: c_int) c_int;
extern "c" fn read(fd: c_int, buf: [*]u8, count: usize) isize;
extern "c" fn write(fd: c_int, buf: [*]const u8, count: usize) isize;
extern "c" fn __errno_location() *c_int;

const Kind = enum { clipboard, primary };

const MimeItem = struct {
    mime: [:0]u8,
    data: []u8,
};

const Snapshot = struct {
    items: std.ArrayList(MimeItem) = .empty,

    fn find(self: *const Snapshot, mime: []const u8) ?[]const u8 {
        for (self.items.items) |item| {
            if (std.mem.eql(u8, item.mime, mime))
                return item.data;
        }
        return null;
    }
};

fn freeItems(items: *std.ArrayList(MimeItem)) void {
    for (items.items) |item| {
        alloc.free(item.mime);
        alloc.free(item.data);
    }
    items.deinit(alloc);
    items.* = .empty;
}

fn clearSnapshot(state: *State) void {
    freeItems(&state.snapshot.items);
}

const OwnedClipboardSource = struct {
    base: c.struct_wlr_data_source,
};

const OwnedPrimarySource = struct {
    base: c.struct_wlr_primary_selection_source,
};

const Transfer = struct {
    fd: c_int = -1,
    data: []u8 = &.{},
    offset: usize = 0,
    source: ?*c.struct_wl_event_source = null,
};

const CaptureSlot = struct {
    capture: *Capture = undefined,
    mime: ?[:0]u8 = null,
    read_fd: c_int = -1,
    write_fd: c_int = -1,
    event_source: ?*c.struct_wl_event_source = null,
    data: std.ArrayList(u8) = .empty,
    done: bool = false,
    ok: bool = false,
};

const Capture = struct {
    kind: Kind,
    source_key: usize = 0,
    slots: std.ArrayList(CaptureSlot) = .empty,
    timer: ?*c.struct_wl_event_source = null,
    total_bytes: usize = 0,
};

const State = struct {
    kind: Kind,
    snapshot: Snapshot = .{},
    capture: ?*Capture = null,
};

var clipboard_state: State = .{ .kind = .clipboard };
var primary_state: State = .{ .kind = .primary };

var set_selection_listener: c.struct_wl_listener = std.mem.zeroes(c.struct_wl_listener);
var set_primary_selection_listener: c.struct_wl_listener = std.mem.zeroes(c.struct_wl_listener);
var initialized: bool = false;

fn cSpan(value: [*c]const u8) []const u8 {
    if (value == null)
        return "";
    return std.mem.span(@as([*:0]const u8, @ptrCast(value)));
}

fn sourceMimeCount(arr: *const c.struct_wl_array) usize {
    if (arr.data == null)
        return 0;
    const count = arr.size / @sizeOf([*c]u8);
    return @min(count, MAX_MIME_TYPES);
}

fn sourceMimeAt(arr: *const c.struct_wl_array, index: usize) [*c]const u8 {
    const data = arr.data orelse return null;
    const ptrs: [*][*c]u8 = @ptrCast(@alignCast(data));
    return ptrs[index];
}

fn setCloexec(fd: c_int) void {
    const flags = fcntl(fd, c.F_GETFD);
    if (flags >= 0)
        _ = fcntl(fd, c.F_SETFD, flags | c.FD_CLOEXEC);
}

fn setNonblock(fd: c_int) void {
    const flags = fcntl(fd, c.F_GETFL);
    if (flags >= 0)
        _ = fcntl(fd, c.F_SETFL, flags | c.O_NONBLOCK);
}

fn stateFor(kind: Kind) *State {
    return if (kind == .clipboard) &clipboard_state else &primary_state;
}

// ---------------------------------------------------------------------------
// Owned in-memory sources
// ---------------------------------------------------------------------------

fn serveSnapshot(snapshot: *const Snapshot, mime_type: [*c]const u8, fd: c_int) void {
    if (fd < 0)
        return;
    if (mime_type == null) {
        _ = close(fd);
        return;
    }

    const payload = snapshot.find(cSpan(mime_type)) orelse {
        _ = close(fd);
        return;
    };
    if (payload.len == 0) {
        _ = close(fd);
        return;
    }

    const copy = alloc.dupe(u8, payload) catch {
        _ = close(fd);
        return;
    };
    const transfer = alloc.create(Transfer) catch {
        alloc.free(copy);
        _ = close(fd);
        return;
    };
    transfer.* = .{ .fd = fd, .data = copy };

    setNonblock(fd);
    transfer.source = c.wl_event_loop_add_fd(
        c.server.event_loop,
        fd,
        c.WL_EVENT_WRITABLE | c.WL_EVENT_ERROR | c.WL_EVENT_HANGUP,
        onTransferWritable,
        transfer,
    );
    if (transfer.source == null) {
        finishTransfer(transfer);
        return;
    }

    // Small payloads usually fit in the pipe immediately; avoid a round trip.
    _ = onTransferWritable(fd, c.WL_EVENT_WRITABLE, transfer);
}

fn finishTransfer(transfer: *Transfer) void {
    if (transfer.source) |source|
        _ = c.wl_event_source_remove(source);
    transfer.source = null;
    if (transfer.fd >= 0) {
        _ = close(transfer.fd);
        transfer.fd = -1;
    }
    alloc.free(transfer.data);
    alloc.destroy(transfer);
}

fn onTransferWritable(fd: c_int, mask: u32, data: ?*anyopaque) callconv(.c) c_int {
    const transfer: *Transfer = @ptrCast(@alignCast(data.?));
    if ((mask & (c.WL_EVENT_ERROR | c.WL_EVENT_HANGUP)) != 0) {
        finishTransfer(transfer);
        return 0;
    }

    while (transfer.offset < transfer.data.len) {
        const n = write(fd, transfer.data.ptr + transfer.offset, transfer.data.len - transfer.offset);
        if (n > 0) {
            transfer.offset += @intCast(n);
            continue;
        }
        if (n == 0) {
            finishTransfer(transfer);
            return 0;
        }
        const err = __errno_location().*;
        if (err == c.EINTR)
            continue;
        if (err == c.EAGAIN or err == c.EWOULDBLOCK)
            return 0;
        finishTransfer(transfer);
        return 0;
    }

    finishTransfer(transfer);
    return 0;
}

fn clipboardSourceSend(source: [*c]c.struct_wlr_data_source, mime_type: [*c]const u8, fd: i32) callconv(.c) void {
    _ = source;
    serveSnapshot(&clipboard_state.snapshot, mime_type, fd);
}

fn clipboardSourceDestroy(source: [*c]c.struct_wlr_data_source) callconv(.c) void {
    const owned: *OwnedClipboardSource = @ptrFromInt(@intFromPtr(source) - @offsetOf(OwnedClipboardSource, "base"));
    alloc.destroy(owned);
}

fn primarySourceSend(source: [*c]c.struct_wlr_primary_selection_source, mime_type: [*c]const u8, fd: i32) callconv(.c) void {
    _ = source;
    serveSnapshot(&primary_state.snapshot, mime_type, fd);
}

fn primarySourceDestroy(source: [*c]c.struct_wlr_primary_selection_source) callconv(.c) void {
    const owned: *OwnedPrimarySource = @ptrFromInt(@intFromPtr(source) - @offsetOf(OwnedPrimarySource, "base"));
    alloc.destroy(owned);
}

var clipboard_impl: c.struct_wlr_data_source_impl = .{
    .send = &clipboardSourceSend,
    .accept = null,
    .destroy = &clipboardSourceDestroy,
    .dnd_drop = null,
    .dnd_finish = null,
    .dnd_action = null,
};

var primary_impl: c.struct_wlr_primary_selection_source_impl = .{
    .send = &primarySourceSend,
    .destroy = &primarySourceDestroy,
};

fn populateMimeArray(arr: *c.struct_wl_array, items: []const MimeItem) bool {
    for (items) |item| {
        const copy = c.strdup(item.mime.ptr);
        if (copy == null)
            return false;
        const slot = c.wl_array_add(arr, @sizeOf([*c]u8)) orelse {
            c.free(copy);
            return false;
        };
        const out: *[*c]u8 = @ptrCast(@alignCast(slot));
        out.* = copy;
    }
    return true;
}

fn createClipboardSource(items: []const MimeItem) ?*OwnedClipboardSource {
    const owned = alloc.create(OwnedClipboardSource) catch return null;
    owned.* = std.mem.zeroes(OwnedClipboardSource);
    c.wlr_data_source_init(&owned.base, &clipboard_impl);
    if (!populateMimeArray(&owned.base.mime_types, items)) {
        c.wlr_data_source_destroy(&owned.base);
        return null;
    }
    return owned;
}

fn createPrimarySource(items: []const MimeItem) ?*OwnedPrimarySource {
    const owned = alloc.create(OwnedPrimarySource) catch return null;
    owned.* = std.mem.zeroes(OwnedPrimarySource);
    c.wlr_primary_selection_source_init(&owned.base, &primary_impl);
    if (!populateMimeArray(&owned.base.mime_types, items)) {
        c.wlr_primary_selection_source_destroy(&owned.base);
        return null;
    }
    return owned;
}

fn installClipboardSnapshot() void {
    if (c.server.seat == null)
        return;
    const items = clipboard_state.snapshot.items.items;
    if (items.len == 0) {
        c.wlr_seat_set_selection(c.server.seat, null, c.wl_display_next_serial(c.server.display));
        return;
    }
    const owned = createClipboardSource(items) orelse return;
    c.wlr_seat_set_selection(c.server.seat, &owned.base, c.wl_display_next_serial(c.server.display));
}

fn installPrimarySnapshot() void {
    if (c.server.seat == null)
        return;
    const items = primary_state.snapshot.items.items;
    if (items.len == 0) {
        c.wlr_seat_set_primary_selection(c.server.seat, null, c.wl_display_next_serial(c.server.display));
        return;
    }
    const owned = createPrimarySource(items) orelse return;
    c.wlr_seat_set_primary_selection(c.server.seat, &owned.base, c.wl_display_next_serial(c.server.display));
}

// ---------------------------------------------------------------------------
// Capture from client data sources
// ---------------------------------------------------------------------------

fn resetCaptureTimer(capture: *Capture) void {
    if (capture.timer) |timer|
        _ = c.wl_event_source_timer_update(timer, CAPTURE_IDLE_TIMEOUT_MS);
}

fn finishSlotRead(slot: *CaptureSlot) void {
    if (slot.event_source) |source|
        _ = c.wl_event_source_remove(source);
    slot.event_source = null;
    if (slot.read_fd >= 0) {
        _ = close(slot.read_fd);
        slot.read_fd = -1;
    }
    if (slot.write_fd >= 0) {
        _ = close(slot.write_fd);
        slot.write_fd = -1;
    }
}

fn destroyCapture(capture: *Capture) void {
    if (capture.timer) |timer|
        _ = c.wl_event_source_remove(timer);
    capture.timer = null;

    for (capture.slots.items) |*slot| {
        finishSlotRead(slot);
        if (slot.mime) |mime|
            alloc.free(mime);
        slot.mime = null;
        slot.data.deinit(alloc);
        slot.data = .empty;
    }
    capture.slots.deinit(alloc);
    capture.slots = .empty;
    alloc.destroy(capture);
}

fn cancelCapture(state: *State) void {
    if (state.capture) |capture| {
        state.capture = null;
        destroyCapture(capture);
    }
}

fn allSlotsDone(capture: *const Capture) bool {
    for (capture.slots.items) |slot| {
        if (!slot.done)
            return false;
    }
    return true;
}

fn finalizeCapture(state: *State) void {
    const capture = state.capture orelse return;
    state.capture = null;

    var new_items: std.ArrayList(MimeItem) = .empty;
    var any_ok = false;

    for (capture.slots.items) |*slot| {
        if (!slot.ok or !slot.done)
            continue;
        const mime = slot.mime orelse continue;
        const data = slot.data.toOwnedSlice(alloc) catch continue;
        slot.data = .empty;
        new_items.append(alloc, .{ .mime = mime, .data = data }) catch {
            alloc.free(mime);
            alloc.free(data);
            continue;
        };
        slot.mime = null;
        any_ok = true;
    }

    destroyCapture(capture);

    if (any_ok and new_items.items.len > 0) {
        if (state.kind == .clipboard) {
            const owned = createClipboardSource(new_items.items) orelse {
                freeItems(&new_items);
                installClipboardSnapshot();
                return;
            };
            freeItems(&state.snapshot.items);
            state.snapshot.items = new_items;
            if (c.server.seat != null)
                c.wlr_seat_set_selection(c.server.seat, &owned.base, c.wl_display_next_serial(c.server.display));
        } else {
            const owned = createPrimarySource(new_items.items) orelse {
                freeItems(&new_items);
                installPrimarySnapshot();
                return;
            };
            freeItems(&state.snapshot.items);
            state.snapshot.items = new_items;
            if (c.server.seat != null)
                c.wlr_seat_set_primary_selection(c.server.seat, &owned.base, c.wl_display_next_serial(c.server.display));
        }
        return;
    }

    freeItems(&new_items);
    // The new source failed or offered nothing usable: fall back to the last
    // persisted snapshot so closing a source during capture does not lose it.
    if (state.kind == .clipboard)
        installClipboardSnapshot()
    else
        installPrimarySnapshot();
}

fn onCaptureReadable(fd: c_int, mask: u32, data: ?*anyopaque) callconv(.c) c_int {
    const slot: *CaptureSlot = @ptrCast(@alignCast(data.?));
    const capture = slot.capture;
    const state = stateFor(capture.kind);

    var buf: [64 * 1024]u8 = undefined;
    while (true) {
        const n = read(fd, &buf, buf.len);
        if (n > 0) {
            const len: usize = @intCast(n);
            if (capture.total_bytes + len > MAX_CAPTURE_BYTES) {
                slot.ok = false;
                slot.done = true;
                finishSlotRead(slot);
                break;
            }
            slot.data.appendSlice(alloc, buf[0..len]) catch {
                slot.ok = false;
                slot.done = true;
                finishSlotRead(slot);
                break;
            };
            capture.total_bytes += len;
            resetCaptureTimer(capture);
            continue;
        }
        if (n == 0) {
            slot.ok = true;
            slot.done = true;
            finishSlotRead(slot);
            break;
        }
        const err = __errno_location().*;
        if (err == c.EINTR)
            continue;
        if (err == c.EAGAIN or err == c.EWOULDBLOCK) {
            if ((mask & (c.WL_EVENT_HANGUP | c.WL_EVENT_ERROR)) != 0) {
                slot.ok = true;
                slot.done = true;
                finishSlotRead(slot);
                break;
            }
            return 0;
        }
        slot.ok = false;
        slot.done = true;
        finishSlotRead(slot);
        break;
    }

    if (allSlotsDone(capture))
        finalizeCapture(state);
    return 0;
}

fn onCaptureTimeout(data: ?*anyopaque) callconv(.c) c_int {
    const capture: *Capture = @ptrCast(@alignCast(data.?));
    const state = stateFor(capture.kind);
    finalizeCapture(state);
    return 0;
}

fn startCapture(state: *State, source_key: usize, mime_types: *const c.struct_wl_array) void {
    cancelCapture(state);

    const count = sourceMimeCount(mime_types);
    if (count == 0) {
        clearSnapshot(state);
        return;
    }

    const capture = alloc.create(Capture) catch return;
    capture.* = .{ .kind = state.kind, .source_key = source_key };

    var index: usize = 0;
    while (index < count) : (index += 1) {
        const raw_mime = sourceMimeAt(mime_types, index);
        if (raw_mime == null)
            continue;
        const mime_text = cSpan(raw_mime);
        if (mime_text.len == 0)
            continue;

        const mime = alloc.dupeSentinel(u8, mime_text, 0) catch continue;
        var fds: [2]c_int = .{ -1, -1 };
        if (closePipeSetup(&fds) != 0) {
            alloc.free(mime);
            continue;
        }

        capture.slots.append(alloc, .{
            .capture = capture,
            .mime = mime,
            .read_fd = fds[0],
            .write_fd = fds[1],
        }) catch {
            _ = close(fds[0]);
            _ = close(fds[1]);
            alloc.free(mime);
            continue;
        };
    }

    if (capture.slots.items.len == 0) {
        alloc.destroy(capture);
        return;
    }

    // All slots are allocated before registering callbacks or sending, so
    // pointers passed to the event loop stay stable.
    for (capture.slots.items) |*slot| {
        const mime = slot.mime.?;
        slot.event_source = c.wl_event_loop_add_fd(
            c.server.event_loop,
            slot.read_fd,
            c.WL_EVENT_READABLE | c.WL_EVENT_ERROR | c.WL_EVENT_HANGUP,
            onCaptureReadable,
            slot,
        );
        if (slot.event_source == null) {
            slot.ok = false;
            slot.done = true;
            finishSlotRead(slot);
            continue;
        }

        const write_fd = slot.write_fd;
        slot.write_fd = -1;
        if (state.kind == .clipboard) {
            const source: [*c]c.struct_wlr_data_source = @ptrFromInt(source_key);
            c.wlr_data_source_send(source, mime.ptr, write_fd);
        } else {
            const source: [*c]c.struct_wlr_primary_selection_source = @ptrFromInt(source_key);
            c.wlr_primary_selection_source_send(source, mime.ptr, write_fd);
        }
    }

    capture.timer = c.wl_event_loop_add_timer(c.server.event_loop, onCaptureTimeout, capture);
    if (capture.timer != null)
        _ = c.wl_event_source_timer_update(capture.timer, CAPTURE_IDLE_TIMEOUT_MS);

    state.capture = capture;
    if (allSlotsDone(capture))
        finalizeCapture(state);
}

fn closePipeSetup(fds: *[2]c_int) c_int {
    if (c.pipe(fds) != 0)
        return -1;
    setCloexec(fds[0]);
    setCloexec(fds[1]);
    setNonblock(fds[0]);
    return 0;
}

// ---------------------------------------------------------------------------
// Seat selection listeners
// ---------------------------------------------------------------------------

fn ownedClipboard(source: [*c]const c.struct_wlr_data_source) bool {
    return source != null and source.*.impl == &clipboard_impl;
}

fn ownedPrimary(source: [*c]const c.struct_wlr_primary_selection_source) bool {
    return source != null and source.*.impl == &primary_impl;
}

export fn handle_seat_set_selection(listener: [*c]c.struct_wl_listener, data: ?*anyopaque) callconv(.c) void {
    _ = listener;
    const seat: [*c]c.struct_wlr_seat = if (data) |ptr|
        @ptrCast(@alignCast(ptr))
    else
        c.server.seat;
    if (seat == null)
        return;

    const state = &clipboard_state;
    const source = seat.*.selection_source;
    if (source == null) {
        if (state.capture == null)
            clearSnapshot(state);
        return;
    }
    if (ownedClipboard(source))
        return;
    if (state.capture) |capture| {
        if (capture.source_key == @intFromPtr(source))
            return;
    }
    startCapture(state, @intFromPtr(source), &source.*.mime_types);
}

export fn handle_seat_set_primary_selection(listener: [*c]c.struct_wl_listener, data: ?*anyopaque) callconv(.c) void {
    _ = listener;
    const seat: [*c]c.struct_wlr_seat = if (data) |ptr|
        @ptrCast(@alignCast(ptr))
    else
        c.server.seat;
    if (seat == null)
        return;

    const state = &primary_state;
    const source = seat.*.primary_selection_source;
    if (source == null) {
        if (state.capture == null)
            clearSnapshot(state);
        return;
    }
    if (ownedPrimary(source))
        return;
    if (state.capture) |capture| {
        if (capture.source_key == @intFromPtr(source))
            return;
    }
    startCapture(state, @intFromPtr(source), &source.*.mime_types);
}

export fn clipboard_init() callconv(.c) void {
    if (initialized or c.server.seat == null)
        return;
    initialized = true;

    set_selection_listener.notify = &handle_seat_set_selection;
    c.wl_signal_add(&c.server.seat.*.events.set_selection, &set_selection_listener);
    set_primary_selection_listener.notify = &handle_seat_set_primary_selection;
    c.wl_signal_add(&c.server.seat.*.events.set_primary_selection, &set_primary_selection_listener);
}

export fn clipboard_clear_selection() callconv(.c) void {
    cancelCapture(&clipboard_state);
    clearSnapshot(&clipboard_state);
}

export fn clipboard_clear_primary() callconv(.c) void {
    cancelCapture(&primary_state);
    clearSnapshot(&primary_state);
}

export fn clipboard_cleanup() callconv(.c) void {
    if (initialized) {
        c.wl_list_remove(&set_selection_listener.link);
        c.wl_list_remove(&set_primary_selection_listener.link);
        initialized = false;
    }
    cancelCapture(&clipboard_state);
    cancelCapture(&primary_state);
    clearSnapshot(&clipboard_state);
    clearSnapshot(&primary_state);
}

// ---------------------------------------------------------------------------
// tests (stub-backed: tests/clipboard_stub.zig)
// ---------------------------------------------------------------------------

const testing = std.testing;

extern var stub_selection_calls: c_int;
extern var stub_selection_source: [*c]c.struct_wlr_data_source;
extern var stub_selection_serial: u32;
extern var stub_primary_set_calls: c_int;
extern var stub_primary_source: [*c]c.struct_wlr_primary_selection_source;
extern var stub_primary_serial: u32;
extern var stub_next_serial: u32;
extern var stub_send_mime: [128]u8;
extern var stub_send_payload: [128]u8;
extern var stub_send_calls: c_int;
extern var stub_timer_updates: c_int;
extern var stub_fd_callbacks: c_int;
extern var stub_fd_mask: u32;
extern var stub_last_fd: c_int;

fn testReset() void {
    cancelCapture(&clipboard_state);
    cancelCapture(&primary_state);
    clearSnapshot(&clipboard_state);
    clearSnapshot(&primary_state);
    clipboard_state.capture = null;
    primary_state.capture = null;
    stub_selection_calls = 0;
    stub_selection_source = null;
    stub_selection_serial = 0;
    stub_primary_set_calls = 0;
    stub_primary_source = null;
    stub_primary_serial = 0;
    stub_next_serial = 7;
    stub_send_mime = std.mem.zeroes([128]u8);
    stub_send_payload = std.mem.zeroes([128]u8);
    stub_send_calls = 0;
    stub_timer_updates = 0;
    stub_fd_callbacks = 0;
    stub_fd_mask = 0;
    stub_last_fd = -1;
}

fn copyZ(dst: []u8, src: []const u8) [:0]u8 {
    const n = @min(dst.len - 1, src.len);
    @memcpy(dst[0..n], src[0..n]);
    dst[n] = 0;
    return dst[0..n :0];
}

fn makeSource(mimes: []const []const u8, out_storage: *[4][16]u8) c.struct_wlr_data_source {
    var source = std.mem.zeroes(c.struct_wlr_data_source);
    c.wl_array_init(&source.mime_types);
    for (mimes, 0..) |mime, i| {
        const dup = copyZ(out_storage[i][0..], mime);
        const slot = c.wl_array_add(&source.mime_types, @sizeOf([*c]u8)) orelse unreachable;
        const dest: *[*c]u8 = @ptrCast(@alignCast(slot));
        dest.* = dup.ptr;
    }
    return source;
}

test "captures selection and serves it after source is gone" {
    testReset();
    var seat = std.mem.zeroes(c.struct_wlr_seat);
    var mime_storage: [4][16]u8 = undefined;
    var source = makeSource(&.{"text/plain"}, &mime_storage);
    source.impl = @ptrFromInt(0x1010);
    seat.selection_source = &source;
    c.server.seat = &seat;

    handle_seat_set_selection(null, &seat);
    try testing.expect(clipboard_state.capture != null);

    // Stub send writes the payload into the pipe before returning; drive the
    // registered read callback to drain it to EOF.
    const capture = clipboard_state.capture.?;
    try testing.expectEqual(@as(usize, 1), capture.slots.items.len);
    const slot = &capture.slots.items[0];
    _ = onCaptureReadable(slot.read_fd, c.WL_EVENT_READABLE, slot);
    try testing.expect(clipboard_state.capture == null);
    try testing.expectEqual(@as(c_int, 1), stub_selection_calls);
    try testing.expect(stub_selection_source != null);
    try testing.expect(ownedClipboard(stub_selection_source));
    try testing.expectEqual(@as(u32, 7), stub_selection_serial);
    try testing.expectEqualStrings("hello clipboard", clipboard_state.snapshot.find("text/plain").?);

    // Serve a paste request from the owned source.
    var fds: [2]c_int = undefined;
    try testing.expectEqual(@as(c_int, 0), c.pipe(&fds));
    c.wlr_data_source_send(stub_selection_source, "text/plain", fds[1]);
    var buf: [64]u8 = undefined;
    const n = read(fds[0], &buf, buf.len);
    try testing.expect(n > 0);
    try testing.expectEqualStrings("hello clipboard", buf[0..@intCast(n)]);
    _ = close(fds[0]);
}

test "clear cancels pending capture and drops cached data" {
    testReset();
    var seat = std.mem.zeroes(c.struct_wlr_seat);
    var mime_storage: [4][16]u8 = undefined;
    var source = makeSource(&.{"text/plain"}, &mime_storage);
    source.impl = @ptrFromInt(0x1010);
    seat.selection_source = &source;
    c.server.seat = &seat;
    handle_seat_set_selection(null, &seat);
    try testing.expect(clipboard_state.capture != null);

    clipboard_clear_selection();
    try testing.expect(clipboard_state.capture == null);
    try testing.expectEqual(@as(usize, 0), clipboard_state.snapshot.items.items.len);
}

test "primary selection capture installs owned primary source" {
    testReset();
    var seat = std.mem.zeroes(c.struct_wlr_seat);
    var mime_storage: [4][16]u8 = undefined;
    var source = std.mem.zeroes(c.struct_wlr_primary_selection_source);
    c.wl_array_init(&source.mime_types);
    const dup = copyZ(mime_storage[0][0..], "text/plain");
    const raw = c.wl_array_add(&source.mime_types, @sizeOf([*c]u8)) orelse unreachable;
    const dest: *[*c]u8 = @ptrCast(@alignCast(raw));
    dest.* = dup.ptr;
    source.impl = @ptrFromInt(0x2020);
    seat.primary_selection_source = &source;
    c.server.seat = &seat;

    handle_seat_set_primary_selection(null, &seat);
    try testing.expect(primary_state.capture != null);
    const capture = primary_state.capture.?;
    const slot = &capture.slots.items[0];
    _ = onCaptureReadable(slot.read_fd, c.WL_EVENT_READABLE, slot);
    try testing.expect(primary_state.capture == null);
    try testing.expectEqual(@as(c_int, 1), stub_primary_set_calls);
    try testing.expect(stub_primary_source != null);
    try testing.expectEqualStrings("hello clipboard", primary_state.snapshot.find("text/plain").?);
}
