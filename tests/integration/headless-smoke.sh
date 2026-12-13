#!/usr/bin/env bash
# Headless integration smoke test (ROADMAP Phase 1).
#
# Boots acwm on the wlroots headless backend with the pixman renderer,
# waits for its readiness pipe, and drives acwm-msg. No GPU, session,
# DBus, or seat is required.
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

cleanup() {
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

export XDG_RUNTIME_DIR="$tmp/run"
export HOME="$tmp/home"
export WLR_BACKENDS=headless
export WLR_RENDERER=pixman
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

echo "headless-smoke: ok"
