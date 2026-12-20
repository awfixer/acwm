---
title: XDG Portals
description: How acwm handles screenshots, screen sharing, files, and the keyring.
---

acwm is in development and the session has no users yet. The supported
portal backend is in-tree `acwm-portal`. `xdg-desktop-portal-gtk` and
`xdg-desktop-portal-wlr` are not part of the session, and there is no
compatibility window where they stay installed as a fallback.

Apps and Flatpaks talk to the `xdg-desktop-portal` frontend
(`org.freedesktop.portal.*`). That frontend calls an impl backend. acwm
ships the impl. The frontend package stays. Secrets stay on
[oo7](/docs/configuration/secrets).

What `acwm-portal` implements today is full-output screenshots. Screen
sharing, the file chooser, settings, wallpaper, notifications, and the
screenshot extras (region, window, color picker) are the rest of the
portal work in the [roadmap](/ROADMAP).
Until an interface lands, that feature is missing. Install neither gtk
nor wlr to fill the gap.

The shipped `acwm-portals.conf` still names `gtk` and `wlr`. Those tokens
are temporary. Each one is deleted in the commit that teaches
`acwm-portal` the interface. Do not rely on them, and do not install the
packages they point at.

## Portal configuration

- **User configuration (priority):** `~/.config/xdg-desktop-portal/acwm-portals.conf`
- **System fallback:** `/usr/share/xdg-desktop-portal/acwm-portals.conf`

acwm sets `WAYLAND_DISPLAY` and `XDG_CURRENT_DESKTOP` for the session
itself. A `dbus-update-activation-environment` line in the compositor
config is unnecessary.

## Screenshots

`acwm-portal` answers `org.freedesktop.impl.portal.Screenshot`. It
captures the output under the pointer and returns a `file://` URI to a
PNG under `$XDG_RUNTIME_DIR/acwm-portal/`.

To capture a named output, set this before the portal starts:

```bash
ACWM_PORTAL_OUTPUT=eDP-1
```

A keybind can call the same backend or a standalone tool (`grim`,
`satty`). Region capture, window capture, and a color picker are not
implemented yet.

## Screen sharing

Screen sharing (OBS, Discord, WebRTC) is not implemented. It will be
`acwm-portal` ScreenCast: monitor, window, cursor modes, and a source
picker, using the capture protocols the compositor already exposes.
PipeWire is the transport that backend will use.

`xdg-desktop-portal-wlr` is not the setup. Its chooser, its config file,
and its known issues do not apply to this session.

## File chooser

Open and save dialogs are not implemented. They will be `acwm-portal`
FileChooser. `xdg-desktop-portal-gtk` is not the file picker for acwm.

## Settings, inhibit, wallpaper, notifications

These impl interfaces are not implemented yet. They land in `acwm-portal`
together with the wallpaper daemon and `acwm-notify`. See the roadmap
for the order.

## Clipboard

The compositor persists the current clipboard and primary selection
in-process: offered MIME payloads are captured into compositor memory and
served from an owned source after the copying client closes. Clipboard
history and recall are not shipped yet; `acwm-clip` will store them on the
data-control protocols the compositor already exports. `cliphist` is not
the session's clipboard manager.

## Secrets

Passwords and tokens (browsers, Git, `libsecret`) go through
[oo7](/docs/configuration/secrets). The NixOS module starts the daemon,
the secret portal, and login unlock when `programs.acwm.oo7.enable` is
set.

```ini
[preferred]
org.freedesktop.impl.portal.Secret=oo7
```

The shipped conf routes `Secret` to oo7. `gnome-keyring` is not the
supported provider.
