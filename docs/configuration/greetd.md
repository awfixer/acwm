---
title: greetd (Login Manager)
description: Use acwm as a greetd greeter compositor with acwm-greeter.
---

# greetd

[greetd](https://sr.ht/~kennylevinsen/greetd/) is a minimal login-manager
daemon that owns PAM, seats and VTs. acwm ships `acwm-greeter`, a tiny
layer-shell greeter client that talks to greetd and renders the
username/password UI — with **acwm itself as the greeter compositor**.

```
greetd → starts `acwm` (greeter session) → acwm starts `acwm-greeter`
       → you log in → greetd starts `acwm` (your session)
```

## Setup (generic distros)

1. Install `greetd` from your distribution.

2. Create a config for the greeter user's acwm instance, e.g.
   `/etc/acwm/greeter/config.conf`:

   ```ini
   # minimal greeter compositor config — no bar, no IPC socket
   exec_once=acwm-greeter
   ```

3. Configure greetd (`/etc/greetd/config.toml`):

   ```toml
   [terminal]
   vt = 1

   [default_session]
   # acwm is the greeter compositor; it starts acwm-greeter from the
   # config below
   command = "acwm -c /etc/acwm/greeter/config.conf"
   user = "greeter"
   ```

   The logged-in user's session command is sent by `acwm-greeter` in
   greetd's `start_session` request (`cmd` defaults to `acwm`; set
   `ACWM_GREETER_COMMAND` in the greeter environment to override it).
   greetd configuration has no `[user_session]` section; `[initial_session]`
   is only for optional automatic login.

   Make sure the `greeter` user can read the config files.

4. Enable/start greetd (e.g. `systemctl enable greetd`).

## NixOS

The acwm NixOS module wires the same setup through greetd:

```nix
programs.acwm = {
  enable = true;
  # optional: enable the greeter (uses the acwm package, creates a
  # minimal greeter config and a `greeter` session entry)
  greeter.enable = true;
};
```

See the [Nix module options](/docs/nix-options) for the full list. The
module automatically includes `greetd` in the oo7 PAM unlock wiring when
both `greeter.enable` and `oo7.enable` are set; custom display managers can
still add more service names through `programs.acwm.oo7.pamServices`.

## Notes

- `acwm-greeter` requires `GREETD_SOCK`, which greetd sets for the greeter
  session — never start it outside a greetd session.
- Multi-session selection (listing `/usr/share/wayland-sessions`) is not
  implemented yet; the session command defaults to `acwm` and can be
  overridden with `ACWM_GREETER_COMMAND`.
- greetd waits for the greeter compositor process to exit before starting
  the user session; `acwm-greeter` asks the greeter acwm instance to quit
  via its IPC socket (`ACWM_INSTANCE_SIGNATURE`) after `start_session`
  succeeds.
- The greeter user's acwm runs like any other acwm instance, so you can
  theme the greeter backdrop (wallpaper, colors) via its config.
