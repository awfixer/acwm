---
title: Quick Start
description: Basic configuration and first steps with acwm.
---

Now that you have acwm installed, let's get your environment set up.

## Initial Setup

1. **Create Configuration Directory**

   acwm looks for configuration files in `~/.config/acwm/`.

   ```bash
   mkdir -p ~/.config/acwm
   ```

2. **Copy Default Config**

   A default configuration file is provided at `/etc/acwm/config.conf`. Copy it to your local directory to start customizing.

   ```bash
   cp /etc/acwm/config.conf ~/.config/acwm/config.conf
   ```

3. **Launch acwm**

   You can now start the compositor from your TTY.

   ```bash
   acwm
   ```

   Optional: To specify a custom config file path:

   ```bash
   acwm -c /path/to/your/config.conf
   ```

## Essential Keybindings

acwm uses the following keybinds by default:

| Key Combination | Action |
| :--- | :--- |
| `Alt` + `Return` | Open Terminal (defaults to `foot`) |
| `Alt` + `Space` / solo `Super` release | Open Launcher (`acwm-launch`) |
| `Alt` + `Q` | Close (Kill) the active window |
| `Super` + `M` | Quit acwm |
| `Super` + `F` | Toggle Fullscreen |
| `Alt` + `Arrow Keys` | Move focus (Left, Right, Up, Down) |
| `Ctrl` + `1-9` | Switch to Tag 1-9 |
| `Alt` + `1-9` | Move window to Tag 1-9 |

> **Warning:** The default bindings rely on specific tools like `foot` (terminal) and `acwm-launch` (launcher). Ensure you have them installed or update your `config.conf` to use your preferred alternatives.

## Session Components

acwm's supported session uses its own companion tools and built-in shell:

| Category | Component |
| :--- | :--- |
| Application Launcher | `acwm-launch` (`acwm-launch.service` user unit preloads it) |
| Terminal Emulator | Your choice; the default config uses `foot` |
| Status Bar | Built-in in-process bar (`bar_enable=1`); external bars are not part of the supported session |
| Clipboard | Built-in in-process clipboard and primary-selection persistence (the latest copy survives closing the source app) |
| Desktop Portal | `xdg-desktop-portal` (frontend) and in-tree `acwm-portal` |
| IPC | `acwm-msg` |

Other session services (notifications, clipboard history, lock screen, dock,
wallpaper, polkit agent, screen sharing and the file chooser) are still on
the roadmap and are not shipped yet. See [XDG portals](/docs/configuration/xdg-portals)
and [ROADMAP.md](ROADMAP.md). External bar, launcher, portal, lock, notification
and clipboard-history implementations are not the supported setup.

## Example Configuration

The shipped default configuration is installed at `/etc/acwm/config.conf` (or
`<prefix>/etc/acwm/config.conf` for a source build) and covers layouts,
animations, window effects, key bindings and the built-in bar. Copy it and
customize it locally as shown above.

## Next Steps

Now that you are up and running, dive deeper into customizing acwm:

- [Configure Monitors](/docs/configuration/monitors) — Set up resolution, scaling, and multi-monitor layouts.
- [Window Rules](/docs/window-management/rules#window-rules) — Define how specific applications should behave.
- [Appearance](/docs/visuals/theming) — Customize colors, borders, gaps, and effects.
