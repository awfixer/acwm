# acwm Roadmap

acwm v0.1.1 is a Wayland compositor. IPC, layouts, input, the in-process
bar, a screenshot portal, and a greetd greeter are in the tree. This
document is the plan for the desktop session around that compositor.

The Zig port is finished. Provenance is in [`UPSTREAM.md`](UPSTREAM.md).
This file does not track it.

State legend: `[x]` done · `[ ]` not started

## Where we are

- Compositor, IPC, layouts, input, animation, and the in-process bar are
  Zig. `bar_enable` defaults to off. The bar draws tags, a special-workspace
  button, battery, a clock, and tray icons.
- The tray is an `org.kde.StatusNotifierWatcher` host. It reads
  `IconName`, `IconPixmap`, and `Status`. Left click calls `Activate`.
  Right click calls `SecondaryActivate`. It does not read `Menu`, speak
  `com.canonical.dbusmenu`, or show tooltips.
- `acwm-portal` implements `org.freedesktop.impl.portal.Screenshot` for
  the full output under the pointer. ScreenCast, FileChooser, Settings,
  Wallpaper, and Notification are not implemented.
- NixOS `programs.acwm.enable` still installs `xdg-desktop-portal-gtk` and
  `xdg-desktop-portal-wlr`. `assets/acwm-portals.conf` still names them.
  Those lines are deleted in the commit that replaces each interface.
  There is no overlap period. The session is in development and has no
  users to keep a fallback for. Secret stays [oo7](docs/configuration/secrets.md).
  The `xdg-desktop-portal` frontend stays. Apps keep talking to
  `org.freedesktop.portal.*`.
- Session lock is the server protocol only. There is no lock UI.
- `acwm-greeter` speaks greetd's JSON socket. It has no user list and no
  session list. greetd itself is external.
- Wallpaper, dock, freedesktop notifications, clipboard history, a
  volume/brightness OSD, and a polkit authentication agent are absent.
  polkitd is started by the NixOS module. Nothing draws the password prompt.
- The compositor persists the current clipboard and primary selection
  in-process so copies survive closing the source client. History/recall
  remains `acwm-clip` work.
- The compositor already exports `wlr-data-control` and `ext-data-control`.
- Tests are 742 stubbed unit tests. CI builds the compositor and runs
  those tests, and it boots the packaged binary on the headless backend
  (`tests/integration/headless-smoke.sh`). CI does not yet map a client
  or read pixels.

## Policy

The supported session is acwm's own shell and its own companion tools.
Standard protocols stay standard, so another bar or another portal can
still run. The docs and the NixOS module will not install or recommend
them. That list includes the gtk and wlr portal backends, mangobar,
Waybar, rofi as the launcher, swaybg, swaylock, mako, cliphist, and an
external polkit agent.

## Phase 1 — Test harness

A test starts `acwm` on the wlroots headless backend with the software
GLES2 renderer. CI needs no GPU. The smoke job runs on a GitHub-hosted
Ubuntu runner because it needs the kernel's udmabuf module, which the
Depot build runners do not provide.

`tests/integration/headless-smoke.sh` is the first slice: it boots the
compositor with `WLR_BACKENDS=headless` and the shipped `assets/config.conf`,
waits on the `-r` readiness pipe, and drives `acwm-msg`.
`zig build headless-test` runs it locally.

- [x] Script outputs: count, mode, scale, transform, hotplug
- [ ] Inject pointer, keyboard, and touch
- [ ] Read pixels back from the headless output
- [ ] Drive `acwm-msg` and assert geometry, tags, focus, layer surfaces,
      and IPC JSON (tags, focus, layers and monitors are covered; client
      geometry waits for a test client)
- [ ] Exit test: map a client, move it, fail when the rectangle is wrong
      The headless smoke test now maps `foot`, checks visibility/focus and
      geometry (10,10,1260x700 on HEADLESS-1), closes it and asserts the
      client list empties and the compositor survives. Moving a mapped
      client and asserting the changed rectangle is still open.
- [x] Wire the harness into the existing CI job

The 742 stub tests stay. They are not this harness.

Later phases add their checks here. A nightly QEMU job (VKMS or
virtio-gpu) covers what headless cannot: atomic modeset, multi-output
hotplug, scale 1 / 1.5 / 2, transforms, unplug during drag, touch-only,
and tablet. wlcs is a protocol-conformance add-on after the harness
exists.

## Phase 2 — Shell

The dock and the bar are in-process scene surfaces. Hidden means the
surface is unmapped and its timers and damage have stopped. A hot edge
stays mapped so a hover can show it. Hover, a keybind, or an urgent
tray icon shows it again.

- [ ] Bottom dock: pinned apps and running windows
- [ ] Top bar stays: tags, tray, clock, battery
- [ ] Autohide is the default for both
- [ ] `acwm-wall`: per-output image or solid color, set and clear over
      IPC, painted on a background layer surface
- [ ] One menu renderer (cairo/pango) for the desktop, the dock, the bar,
      and tray items
- [ ] Desktop right-click: change wallpaper, clear wallpaper, per output
- [ ] Dock right-click: pin, unpin, close, launch
- [ ] Tray: `Menu` object path and `com.canonical.dbusmenu` (layout,
      events, AboutToShow)
- [ ] Tray: `ContextMenu`, `Scroll`, tooltip, attention icon
- [ ] Tray: `ItemIsMenu` opens the menu on left click

## Phase 3 — Session services

- [ ] `acwm-notify` owns `org.freedesktop.Notifications`. Do not disturb,
      timeout, actions, and a history list. `acwm-nag` stays the one-shot
      config popup. The portal Notification interface forwards here.
- [ ] `acwm-clip` stores clipboard history on the data-control protocols
      the compositor already exports. Recall from a keybind and from the
      shell.
- [ ] Volume and brightness OSD, drawn in-process. The keys call PipeWire
      or WirePlumber, and logind or the sysfs backlight. acwm does not
      grow a sound server.

## Phase 4 — Trust UI

- [ ] `acwm-lock` on `ext-session-lock-v1`. One surface per output before
      the compositor sends `locked`. Password, PAM, clock, capslock,
      failure backoff, and DPMS while locked.
- [ ] If the lock client dies, the compositor stays locked and restarts it
- [ ] Screenshot and screencast refuse lock surfaces
- [ ] `acwm-polkit` registers
      `org.freedesktop.PolicyKit1.AuthenticationAgent` and uses the same
      prompt widgets as the lock screen
- [ ] The session starts the agent. polkitd stays the system daemon and
      stays out of this tree

## Phase 5 — Login

The greeter work lands on the current greetd socket first. The UI is
not blocked on the daemon port.

- [ ] `acwm-greeter`: user list, `/usr/share/wayland-sessions`, theming
- [ ] In-tree Zig greetd, protocol-compatible with greetd's JSON IPC
      (`CreateSession`, `PostAuthMessageResponse`, `StartSession`,
      `CancelSession`)
- [ ] Root daemon, root session worker, PAM (`authenticate`, `acct_mgmt`,
      `setcred`, `open_session`), VT selection, privilege drop
- [ ] Protocol tests against that IPC before the port is the default
- [ ] External greetd remains a supported daemon until that switch

## Phase 6 — Portal backend

One `acwm-portal` process implements the impl interfaces. The frontend
stays. Secret stays oo7. Each interface below is removed from
`assets/acwm-portals.conf` and `nix/nixos-modules.nix` in the commit
that lands it. No `acwm;wlr` line, and no gtk default.

- [ ] ScreenCast: monitor, window, cursor modes, and a source picker.
      Uses `ext-image-copy-capture` and `zwlr_screencopy`. Drops
      `xdg-desktop-portal-wlr`.
- [ ] Settings: color-scheme, accent, reduced-motion
- [ ] Inhibit: mapped to the compositor's idle inhibit
- [ ] Wallpaper: `SetWallpaperFile` and `SetWallpaperURI` call `acwm-wall`
- [ ] Screenshot: region, window, and a color picker, on top of the
      full-output capture that already exists
- [ ] FileChooser: open and save
- [ ] Notification: forwards to `acwm-notify`

## Phase 7 — The default session

- [ ] `programs.acwm.enable` starts the bar, dock, wallpaper,
      notifications, clipboard history, OSD, lock, polkit agent, and
      `acwm-portal`
- [ ] The greeter option uses the in-tree greetd once Phase 5 has made
      it the default
- [ ] Default config turns the shell on, including autohide
- [ ] Rewrite the remaining docs (quick start, status bar, example
      config) so they describe this session. The portal pages are
      updated with the roadmap, ahead of this phase.

## Not this roadmap

Tracked so they are not lost, and not mixed into the session work.

- Bar widget API for user-drawn modules
- `secret://` references in config
- Signed releases and written changelogs
- AUR and further distro packaging
- Moving `acwm-nag`, `acwm-launch`, and `acwm-greeter` from `client_ffi`
  onto zig-wayland
