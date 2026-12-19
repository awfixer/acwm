#!/usr/bin/env bash
# Headless integration smoke test (ROADMAP Phase 1).
#
# Boots acwm on the wlroots headless backend with the software GLES2
# renderer (llvmpipe), waits for its readiness pipe, and drives acwm-msg.
# No GPU, session, DBus, or seat is required.
#
# Usage: headless-smoke.sh [acwm] [acwm-msg] [config]
# The binaries default to zig-out/bin; the config defaults to the shipped
# assets/config.conf, falling back to a minimal generated one.

set -euo pipefail

acwm=${1:-zig-out/bin/acwm}
acwm_msg=${2:-zig-out/bin/acwm-msg}
config=${3:-}

for bin in "$acwm" "$acwm_msg"; do
    if [ ! -x "$bin" ]; then
        echo "headless-smoke: not executable: $bin" >&2
        exit 1
    fi
done

tmp=$(mktemp -d "${TMPDIR:-/tmp}/acwm-headless.XXXXXX")
pid=
client_pid=

cleanup() {
    if [ -n "$client_pid" ]; then
        kill -TERM "$client_pid" 2>/dev/null || true
        wait "$client_pid" 2>/dev/null || true
        client_pid=
    fi
    if [ -n "$pid" ]; then
        kill -TERM "$pid" 2>/dev/null || true
        for _ in $(seq 1 20); do
            kill -0 "$pid" 2>/dev/null || break
            sleep 0.1
        done
        kill -KILL "$pid" 2>/dev/null || true
        wait "$pid" 2>/dev/null || true
    fi
    rm -rf "$tmp"
}
trap cleanup EXIT

mkdir -p "$tmp/run" "$tmp/home"
chmod 700 "$tmp/run"

if [ -z "$config" ]; then
    if [ -r assets/config.conf ]; then
        # Prefer the config users actually get. It exercises the full
        # binding table, including the conflict scan.
        config=assets/config.conf
    else
        # Keep the fallback deterministic: no animation and no in-process
        # bar (the bar wants a session bus).
        config=$tmp/config.conf
        cat >"$config" <<'EOF'
animations=0
layer_animations=0
bar_enable=0
EOF
    fi
fi
if [ ! -r "$config" ]; then
    echo "headless-smoke: unreadable config: $config" >&2
    exit 1
fi

# wlroots falls back to a tiny built-in cursor when no theme resolves, and
# llvmpipe's SIMD path faults on that image's row pitch. Layer a real theme
# over the config under test so the software renderer path is stable.
config_abs=$(realpath "$config")
config=$tmp/config.overlay.conf
{
    printf 'source=%s\n' "$config_abs"
    printf 'cursor_theme=Adwaita\n'
    printf 'cursor_size=24\n'
} >"$config"

export XDG_RUNTIME_DIR="$tmp/run"
export HOME="$tmp/home"
export WLR_BACKENDS=headless
# scenefx's renderer is GLES2-only. Use the GPU when a DRM render node
# exists; otherwise force Mesa's software EGL device, which needs no GPU and
# no DRM node.
if [ -n "${WLR_RENDERER_FORCE_SOFTWARE:-}" ] || ! ls /dev/dri/renderD* >/dev/null 2>&1; then
    export WLR_RENDERER_FORCE_SOFTWARE=1
    export WLR_RENDERER_ALLOW_SOFTWARE=1
    # With a DMA-BUF-only renderer and no DRM fd, wlroots' udmabuf allocator
    # is the only one that can allocate output buffers.
    if [ ! -e /dev/udmabuf ]; then
        echo "headless-smoke: no DRM render node and no /dev/udmabuf;" >&2
        echo "headless-smoke: load it with: sudo modprobe udmabuf" >&2
        exit 1
    fi
fi
# Mesa's on-disk shader cache races/crashes under llvmpipe in the CI sandbox,
# and the test has no use for a persistent cache anyway.
export MESA_SHADER_CACHE_DISABLE=true
export WLR_HEADLESS_OUTPUTS=1

"$acwm" -c "$config" -r 3 3>"$tmp/ready" >"$tmp/acwm.out" 2>"$tmp/acwm.err" &
pid=$!

ready=false
for _ in $(seq 1 100); do
    if [ -s "$tmp/ready" ]; then
        ready=true
        break
    fi
    if ! kill -0 "$pid" 2>/dev/null; then
        break
    fi
    sleep 0.1
done

fail() {
    echo "headless-smoke: FAIL: $*" >&2
    echo "--- acwm stderr ---" >&2
    cat "$tmp/acwm.err" >&2 || true
    exit 1
}

if [ "$ready" != true ]; then
    fail "acwm did not become ready"
fi

sock=
for _ in $(seq 1 50); do
    sock=$(find "$XDG_RUNTIME_DIR" -maxdepth 1 -name 'acwm-*.sock' -print -quit)
    if [ -n "$sock" ]; then
        break
    fi
    sleep 0.1
done
if [ -z "$sock" ]; then
    fail "IPC socket not found in $XDG_RUNTIME_DIR"
fi
export ACWM_INSTANCE_SIGNATURE="$sock"

msg() {
    timeout 5 "$acwm_msg" "$@"
}

expect_contains() {
    local haystack=$1 needle=$2 what=$3
    case "$haystack" in
        *"$needle"*) ;;
        *) fail "$what: expected '$needle' in: $haystack" ;;
    esac
}

# --- one headless output, default state -------------------------------
version=$(msg get version) || fail "get version"
expect_contains "$version" '"version":"acwm-' "version"

monitors=$(msg get all-monitors) || fail "get all-monitors"
expect_contains "$monitors" '"name":"HEADLESS-1"' "monitor name"
expect_contains "$monitors" '"width":1280' "monitor width"
expect_contains "$monitors" '"height":720' "monitor height"
expect_contains "$monitors" '"scale":1' "monitor scale"
expect_contains "$monitors" '"transform":0' "monitor transform"
expect_contains "$monitors" '"tag_num":9' "tag count"

tags=$(msg get tags HEADLESS-1) || fail "get tags"
expect_contains "$tags" '"active_tags":[1]' "active tag 1"

clients=$(msg get all-clients) || fail "get all-clients"
[ "$clients" = '{"clients":[]}' ] || fail "expected no clients, got: $clients"

layers=$(msg get all-layers) || fail "get all-layers"
[ "$layers" = '{"layers":[]}' ] || fail "expected no layer surfaces, got: $layers"

# --- IPC dispatch changes compositor state ----------------------------
msg dispatch view,2,0 >/dev/null || fail "dispatch view,2,0"
tags=$(msg get tags HEADLESS-1) || fail "get tags after view,2"
expect_contains "$tags" '"active_tags":[2]' "active tag 2"

msg dispatch view,1,0 >/dev/null || fail "dispatch view,1,0"
tags=$(msg get tags HEADLESS-1) || fail "get tags after view,1"
expect_contains "$tags" '"active_tags":[1]' "restored active tag 1"

# --- output hotplug ----------------------------------------------------
msg dispatch create_virtual_output,HEADLESS-2 >/dev/null || fail "create virtual output"
monitors=$(msg get all-monitors) || fail "get all-monitors after hotplug"
expect_contains "$monitors" '"name":"HEADLESS-2"' "hotplugged monitor name"
expect_contains "$monitors" '"width":1920' "hotplugged monitor width"
expect_contains "$monitors" '"height":1080' "hotplugged monitor height"

count=$(printf '%s' "$monitors" | grep -o '"name":"HEADLESS-[0-9]*"' | wc -l | tr -d ' ' || true)
[ "$count" = 2 ] || fail "expected 2 monitors after hotplug, got $count"

# --- monitor focus -----------------------------------------------------
msg dispatch focusmon,right >/dev/null || fail "dispatch focusmon,right"
monitors=$(msg get all-monitors) || fail "get all-monitors after focusmon"
expect_contains "$monitors" '"name":"HEADLESS-2","active":true' "HEADLESS-2 focused"

active=$(printf '%s' "$monitors" | grep -o '"active":true' | wc -l | tr -d ' ' || true)
[ "$active" = 1 ] || fail "expected exactly one active monitor, got $active"

# --- client map/geometry/unmap exit probe -----------------------------
# Focus HEADLESS-1 again so the new client lands on the known 1280x720 output.
msg dispatch focusmon,left >/dev/null || fail "dispatch focusmon,left"
monitors=$(msg get all-monitors) || fail "get all-monitors after focusmon left"
expect_contains "$monitors" '"name":"HEADLESS-1","active":true' "HEADLESS-1 focused again"

command -v foot >/dev/null 2>&1 || fail "foot is required for client map probe"
wayland_display=$(basename "$(find "$XDG_RUNTIME_DIR" -maxdepth 1 -name 'wayland-*' ! -name '*.lock' -print -quit)")
[ -n "$wayland_display" ] || fail "no Wayland display socket in $XDG_RUNTIME_DIR"
export WAYLAND_DISPLAY="$wayland_display"
foot --app-id=acwm-smoke -e sleep 30 >"$tmp/foot.out" 2>"$tmp/foot.err" &
client_pid=$!

clients=
for _ in $(seq 1 50); do
    clients=$(msg get all-clients) || fail "get all-clients while client maps"
    case "$clients" in
        *'"appid":"acwm-smoke"'*) break ;;
    esac
    sleep 0.1
done
case "$clients" in
    *'"appid":"acwm-smoke"'*) ;;
    *) fail "test client did not map; foot stderr: $(cat "$tmp/foot.err" 2>/dev/null)" ;;
esac
expect_contains "$clients" '"is_visible":true' "mapped client visible"
expect_contains "$clients" '"is_focused":true' "mapped client focused"
expect_contains "$clients" '"x":10,"y":10,"width":1260,"height":700' "mapped client geometry"

kill -TERM "$client_pid" 2>/dev/null || true
wait "$client_pid" 2>/dev/null || true
client_pid=

clients=
for _ in $(seq 1 50); do
    clients=$(msg get all-clients) || fail "get all-clients after client exits"
    [ "$clients" = '{"clients":[]}' ] && break
    sleep 0.1
done
[ "$clients" = '{"clients":[]}' ] || fail "expected client to be removed after unmap, got: $clients"
kill -0 "$pid" 2>/dev/null || fail "compositor died on client map/unmap"

echo "headless-smoke: ok"
