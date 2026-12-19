<div align="center">
  <img src="acwm.png" alt="acwm" width="140"/>

  <h1>acwm</h1>

  <p><b>A</b> fast, practical Wayland compositor with a built-in status bar,
  native secrets and its own greeter — written in <b>Zig</b>.</p>

  <p><code>v0.1.1</code> · GPL-3.0 · Linux / wlroots 0.20</p>
</div>

---

acwm is a wlroots-based Wayland compositor in the dwl tradition: small, fast
to build, tags instead of workspaces — extended into something usable
day-to-day without the bloat. It ships as one package with the tools a real
session needs: an IPC client, a notification daemon, an app launcher, a
screenshot portal backend, a greetd greeter, and a secrets stack.

## Highlights

- **Built-in status bar** — rendered in-process as scene nodes: tag buttons,
  clock, battery, and an SNI system tray over sd-bus. No external bar needed.
  (`bar_enable=1`)
- **Tags, not workspaces** — each tag keeps its own independent layout
- **Smooth animations** — window open/move/close, tag transitions, layer
  surfaces (via scenefx)
- **Flexible layouts** — scroller, master-stack, monocle, dwindle, grid and
  more; per-client size weights with frame-accurate drag refreshing
- **Rich window states** — swallow, minimize, maximize, global, overlay,
  fakefullscreen
- **Built-in idle handling** — `idle_after` / `idle_command` /
  `resume_command`, hot-reloadable, honors session lock and idle inhibit
- **Native screenshot portal** — `acwm-portal` answers
  `org.freedesktop.impl.portal.Screenshot` directly; no external portal
  backend needed
- **Secrets built in** — pinned [oo7](https://github.com/linux-credentials/oo7)
  integration: keyring daemon, secret portal, login unlock via PAM
- **Own greeter** — `acwm-greeter` + greetd: acwm is its own login
  compositor, no SDDM required
- **Excellent xwayland support** — X11 apps without friction (no blurry
  scaling)
- **Sway-like scratchpad, hycov-style overview, text-input v2/v3**
- **IPC** — query and drive the compositor from scripts
- **Hot-reload config** — keybind and option changes without restart
- **Zero flickering** — every frame is correct

## Components

| Binary | Role |
|---|---|
| `acwm` | the compositor |
| `acwm-msg` | IPC client (query state, send commands) |
| `acwm-nag` | layer-shell notification client |
| `acwm-launch` | app launcher (`.desktop`, Flatpak, AppImage, running windows) |
| `acwm-portal` | screenshot portal backend |
| `acwm-greeter` | greetd greeter client |
| `oo7-daemon` / `oo7-portal` / `oo7-cli` | Secret Service provider (shipped pinned) |

## Install

### Nix / NixOS

```bash
# package
nix build github:iresolvedllc/acwm

# NixOS module (compositor + portals + oo7 + greeter wiring)
# flake.nix:
#   inputs.acwm.url = "github:iresolvedllc/acwm";
# configuration.nix:
{
  imports = [ inputs.acwm.nixosModules.acwm ];
  programs.acwm = {
    enable = true;
    oo7.enable = true;          # keyring + PAM unlock
    greeter.enable = true;      # greetd + acwm-greeter
  };
}
```

Home Manager options are also exposed (`hmModules.acwm`).

### Other distributions

acwm is not packaged by distributions yet. Build from source:

```bash
git clone https://github.com/iresolvedllc/acwm.git
cd acwm

# Zig build (Zig 0.17.1), installed system-wide:
sudo zig build --prefix=/usr -Doptimize=ReleaseFast
```

Dependencies: `wayland`, `wayland-protocols`, `wlroots 0.20`, `scenefx 0.5`,
`libinput`, `libxkbcommon`, `pixman`, `pcre2`, `pango`/`cairo`, `cjson`,
`gdk-pixbuf`, `libdrm`, `xcb` + `xcb-util-wm` (Xwayland support),
`libdisplay-info`, `hwdata`, `seatd`, and `libsystemd` (bar tray + portal
backend). Zig 0.17.1 is required (`zig version` must print 0.17.1).

Distribution packages (RPM v4/v6, Void XBPS, Gentoo, Guix, Nix) are described
in [PACKAGING.md](PACKAGING.md).

Then copy the default config (distro packages install it under `/etc`; a
source install puts it under `<prefix>/etc`):

```bash
cp /etc/acwm/config.conf ~/.config/acwm/config.conf
```

## Documentation

Full documentation lives in [`docs/`](docs/) — configuration reference
(`docs/configuration/`), keybinds and gestures, portal and secrets setup
([oo7](docs/configuration/secrets.md)), the
[greetd greeter](docs/configuration/greetd.md), Nix module options
(`docs/nix-options.md`).

## Status

The compositor core is Zig. Every first-party compositor module —
config, IPC, layout, input, protocols, bar/tray, overview, switcher,
animation, monitor/client management, main setup/runtime — lives in Zig
behind the original C ABI, with 742 unit tests:

```bash
zig build test           # unit tests
zig build headless-test  # headless integration smoke test
zig build                # compositor + all clients
```

The Zig build is the only build system; meson has been removed and the nix
package builds with `zig build`. The first-party model now lives in native
Zig (`src/core/types.zig` + `src/core/functions.zig`); the compositor's
C-translation unit is third-party only (`src/ffi_headers.zig`).
Every first-party header is deleted and all 79 test stubs are Zig.
There is no first-party C left: `acwm-msg`, `acwm-nag`, `acwm-launch`,
`acwm-portal` and `acwm-greeter` are Zig (`src/client/`). The portal uses
zig-wayland; the other clients use the libwayland client API through
`client_ffi`. `zig-wayland` is vendored under `vendor/zig-wayland` so
source and distro builds stay offline.

The work that remains is the session layer around the compositor: the
rest of the headless integration harness, the dock and wallpaper shell,
notifications, clipboard history, lock and polkit UI, the greeter user
list, and the rest of `acwm-portal`. [ROADMAP.md](ROADMAP.md) tracks it.

## License

GPL-3.0. acwm is a derivative work of the
[mangowc](https://github.com/mangowm/mango) compositor by DreamMaoMao —
see [`UPSTREAM.md`](UPSTREAM.md) for the full lineage record, and the
acknowledgements below for everything acwm builds on.

## Acknowledgements

- [wlroots](https://gitlab.freedesktop.org/wlroots/wlroots) — Wayland protocol implementation
- [dwl](https://codeberg.org/dwl/dwl) — the foundation lineage
- [scenefx](https://github.com/wlrfx/scenefx) — window effects
- [sway](https://github.com/swaywm/sway) — protocol reference
- [greetd](https://sr.ht/~kennylevinsen/greetd/) — login manager daemon
- [oo7](https://github.com/linux-credentials/oo7) — Secret Service provider
- [zig-wlroots](https://codeberg.org/ifreund/zig-wlroots) / river — the Zig compositor pathfinders
