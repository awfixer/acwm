---
title: Status Bar
description: Configure the built-in status bar for acwm.
---

## Built-in bar

acwm ships a minimal floating bar rendered by the compositor itself (no extra
process). It shows tag buttons on the left, and the SNI system tray, battery and
a clock on the right. It is off by default; enable it with:

```bash
bar_enable=1
```

Works out of the box: the missing-tray build (`-Dtray=disabled`) keeps the bar
without tray icons. Battery is polled from `/sys/class/power_supply`; charging
batteries show a `⚡` marker (plugged-in batteries that are `Full` or
`Not charging` do not), and the clock wakes once per minute unless the format
contains `%S`.

## Options

| Option | Default | Description |
| :--- | :--- | :--- |
| `bar_enable` | `0` | Enable the built-in bar. |
| `bar_height` | `30` | Bar height in logical px. |
| `bar_top_gap` | `6` | Float gap above the bar. |
| `bar_lr_gap` | `6` | Float gap on the left/right edges. |
| `bar_corner_radius` | `10` | Bar background corner radius. |
| `bar_background_color` | `0x9f1a1b26` | Bar surface color. |
| `bar_clock_format` | `%H:%M` | `strftime` format of the clock. |
| `bar_battery_interval` | `300000` | Battery poll interval in ms. |
| `bar_tray_icon_size` | `20` | Tray icon size in logical px. |
| `bar_decorate_font_desc` | `monospace Bold 13` | Widget font. |
| `bar_decorate_fg_color` | `0xffc0caf5` | Text color (idle tags / tray labels). |
| `bar_decorate_focus_fg_color` | `0xff1d2021` | Text color of the active tag. |
| `bar_decorate_focus_bg_color` | `0xff7aa2f7` | Background color of the active tag. |
| `bar_decorate_padding_x` | `6` | Side padding of the bar content. |

## Interaction

Tag state: transparent = empty, focused colors = current tag, `urgentcolor` =
a window on that tag is urgent. The `S` button (shown while the special
workspace has windows) toggles the special view. Clicking a tag button switches
to it; clicking a tray icon activates the item (right click = secondary
action).

External bar implementations are not part of the supported acwm session. A
dock, autohide and the full tray menu/tooltip support are tracked in
[ROADMAP.md](ROADMAP.md).
