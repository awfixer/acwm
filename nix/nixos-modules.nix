self:
{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.programs.acwm;
in
{
  disabledModules = [ "programs/wayland/acwm.nix" ];

  options = {
    programs.acwm = {
      enable = lib.mkEnableOption "acwm, a wayland compositor based on dwl";
      addLoginEntry = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = "Whether to add a login entry to the display manager for acwm. Only has effect if a display manager is configured (e.g. SDDM, GDM via `services.displayManager`).";
      };
      package = lib.mkOption {
        type = lib.types.package;
        default = self.packages.${pkgs.stdenv.hostPlatform.system}.acwm;
        description = "The acwm package to use";
      };
      oo7 = {
        enable = lib.mkEnableOption ''
          oo7 Secret Service integration: a session keyring daemon
          (org.freedesktop.secrets), the secret portal backend and
          keyring unlock at login via `pam_oo7`.
        '';
        package = lib.mkOption {
          type = lib.types.package;
          default = self.packages.${pkgs.stdenv.hostPlatform.system}.oo7;
          defaultText = lib.literalExpression "self.packages.\${pkgs.stdenv.hostPlatform.system}.oo7";
          description = "The oo7 package providing oo7-daemon, the secret portal backend and oo7-cli.";
        };
        pamServices = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [
            "sddm"
            "login"
            "passwd"
          ];
          description = ''
            PAM services that unlock the user's keyring at login (and update
            its password on password changes) via the built-in
            `security.pam.services.<name>.oo7` wiring.
          '';
        };
      };
      greeter = {
        enable = lib.mkEnableOption ''
          the greetd greeter: acwm runs as the greeter compositor and starts
          `acwm-greeter` from the greeter user's config. Requires greetd
          (enabled automatically).
        '';
        config = lib.mkOption {
          type = lib.types.lines;
          default = "exec_once=acwm-greeter";
          description = ''
            acwm config file for the greeter session (written to
            `/etc/acwm/greeter/config.conf`). The default starts the
            `acwm-greeter` client on a bar-less compositor.
          '';
        };
      };
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      cfg.package
    ] ++ lib.optional cfg.oo7.enable cfg.oo7.package;

    # Register oo7's systemd user units (daemon + secret portal) with the
    # user manager so dbus SystemdService activation resolves. The daemon
    # starts with the session so PAM's login helper can hand it the login
    # secret (and trigger one-time v0 keyring migration) at login.
    systemd.packages = lib.optional cfg.oo7.enable cfg.oo7.package;

    systemd.user.services = lib.mkMerge [
      (lib.mkIf cfg.oo7.enable {
        oo7-daemon.wantedBy = [ "default.target" ];
      })
      {
        acwm-launch = {
          description = "acwm application launcher";
          documentation = [ "man:acwm-launch(1)" ];
          after = [ "graphical-session.target" ];
          partOf = [ "graphical-session.target" ];
          requisite = [ "graphical-session.target" ];
          wantedBy = [ "graphical-session.target" ];
          serviceConfig = {
            Type = "simple";
            ExecStart = "${cfg.package}/bin/acwm-launch --daemon";
            Restart = "on-failure";
            RestartSec = 2;
            StandardError = "journal";
          };
        };
      }
    ];

    # oo7-daemon needs CAP_IPC_LOCK to lock secret memory; the unit shipped by
    # cfg.oo7.package executes /run/wrappers/bin/oo7-daemon.
    security.wrappers = lib.mkIf cfg.oo7.enable {
      oo7-daemon = {
        owner = "root";
        group = "root";
        capabilities = "cap_ipc_lock=ep";
        source = "${cfg.oo7.package}/bin/oo7-daemon";
      };
    };

    assertions = [
      {
        assertion = !cfg.oo7.enable || (cfg.oo7.package.version or null) == pkgs.oo7-pam.version;
        message = "programs.acwm.oo7.package must match nixpkgs oo7-pam (${pkgs.oo7-pam.version}) so the PAM and daemon login protocols agree.";
      }
    ];

    xdg.portal = {
      enable = lib.mkDefault true;

      config = {
        acwm = {
          default = [
            "gtk"
          ];
          # except those
          "org.freedesktop.impl.portal.Secret" =
            lib.optionals cfg.oo7.enable [ "oo7" ]
            ++ lib.optionals (!cfg.oo7.enable) [ "gnome-keyring" ];
          "org.freedesktop.impl.portal.ScreenCast" = [ "wlr" ];
          # acwm-portal (screenshot) is part of the acwm package; wlr stays as
          # a fallback for packages built without libsystemd.
          "org.freedesktop.impl.portal.Screenshot" = [ "acwm" "wlr" ];

          # wlr does not have this interface
          "org.freedesktop.impl.portal.Inhibit" = [ ];
        };
      };
      extraPortals =
        with pkgs;
        [
          xdg-desktop-portal-wlr
          xdg-desktop-portal-gtk
        ]
        ++ lib.optional cfg.oo7.enable cfg.oo7.package;

      wlr.enable = lib.mkDefault true;

      configPackages = [ cfg.package ];
    };

    # Keyring unlock at login for the configured PAM services. Uses the
    # nixpkgs-maintained oo7 PAM rule placement (correct position after
    # password entry) — nixpkgs' `oo7-pam` must match our pinned oo7.
    # Only wire PAM when oo7 is actually enabled: enabling acwm with a
    # different Secret Service provider (e.g. gnome-keyring) must not
    # inject pam_oo7 into the login stack.
    security.pam.services = lib.mkIf cfg.oo7.enable (
      lib.listToAttrs (
        map
          (name: lib.nameValuePair name { oo7.enable = lib.mkDefault true; })
          (lib.unique (
            cfg.oo7.pamServices
            ++ lib.optional cfg.greeter.enable "greetd"
          ))
      )
    );

    security.polkit.enable = lib.mkDefault true;

    services.greetd = lib.mkIf cfg.greeter.enable {
      enable = lib.mkDefault true;
      settings = {
        # acwm itself is the greeter compositor. The user session command
        # is sent by acwm-greeter in start_session's cmd field; greetd has
        # no [user_session] section.
        default_session.command = lib.mkDefault "${cfg.package}/bin/acwm -c /etc/acwm/greeter/config.conf";
        default_session.user = lib.mkDefault "greeter";
      };
    };

    # The compositor treats /etc/acwm/config.conf as the system fallback
    # when ~/.config/acwm/config.conf is absent. Install the package's
    # default there so programs.acwm.enable works without Home Manager.
    environment.etc = lib.mkMerge [
      {
        "acwm/config.conf".source = "${cfg.package}/etc/acwm/config.conf";
        "acwm/config.toml".source = "${cfg.package}/etc/acwm/config.toml";
      }
      (lib.mkIf cfg.greeter.enable {
        "acwm/greeter/config.conf".text = cfg.greeter.config;
      })
    ];

    programs.xwayland.enable = lib.mkDefault true;

    services = {
      displayManager.sessionPackages = lib.mkIf cfg.addLoginEntry [ cfg.package ];

      graphical-desktop.enable = lib.mkDefault true;
    };
  };
}
