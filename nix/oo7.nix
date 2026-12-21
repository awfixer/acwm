# oo7 — Secret Service provider (pinned fork-agnostic integration package).
#
# Packages the parts nixpkgs does not ship (oo7-daemon, oo7-daemon-login and
# the secret portal backend) from the pinned upstream tag, with all components
# built from the SAME source so the PAM<->daemon socket protocol and portal bus
# names always match. nixpkgs already provides `oo7-pam` (used by the built-in
# `security.pam.services.<name>.oo7` option) and `oo7` (client lib) at the same
# version — when bumping the pin here, check that nixpkgs `oo7-pam` matches.
{
  lib,
  rustPlatform,
  src,
  version ? "0.7.3",
}:

rustPlatform.buildRustPackage {
  pname = "oo7";
  inherit version;

  inherit src;

  # oo7 0.7.3 locks ashpd 0.14.2, whose RetrieveOptions deserializer rejects
  # the empty options dictionary that Chromium/CEF and Flatpak apps send to
  # the Secret portal ("missing field `token`"). ashpd 0.14.3 makes `token`
  # optional. Keep the 0.7.3 pin (nixpkgs oo7-pam is 0.7.3) and patch only
  # the locked dependency.
  patches = [ ./oo7-ashpd-0.14.3.patch ];
  cargoLock = {
    lockFileContents = lib.replaceStrings
      [
        ''name = "ashpd"
version = "0.14.2"
source = "registry+https://github.com/rust-lang/crates.io-index"
checksum = "b2cdaefc3d7fbc3a90a868ae471cf8b35407b7186c95ffc63bb787cbd5cf9fa5"''
      ]
      [
        ''name = "ashpd"
version = "0.14.3"
source = "registry+https://github.com/rust-lang/crates.io-index"
checksum = "b60a01f4fbcba6a522ec4d285893bd0ce36f5987a8b3bf636e6aeb2d2acdf8ac"''
      ]
      (builtins.readFile "${src}/Cargo.lock");
  };

  # Only the session-side components; the client library and credential
  # helpers (cargo-credential, git-credential, python bindings) are nixpkgs'
  # job and stay out of this closure. The `oo7-daemon` package builds both
  # `oo7-daemon` and `oo7-daemon-login`.
  cargoBuildFlags = [
    "-p"
    "oo7-daemon"
    "-p"
    "oo7-portal"
    "-p"
    "oo7-cli"
  ];

  # Tests need a running session bus / daemon.
  doCheck = false;

  postInstall = ''
    mkdir -p \
      $out/bin \
      $out/lib/systemd/user \
      $out/share/dbus-1/services \
      $out/share/xdg-desktop-portal/portals \
      $out/share/applications

    # --- systemd user units (upstream hardening preserved) ---
    # oo7-daemon needs CAP_IPC_LOCK to mlock secret memory; the NixOS module
    # installs the capability wrapper at /run/wrappers/bin/oo7-daemon.
    substitute ${src}/server/data/oo7-daemon.service.in \
      $out/lib/systemd/user/oo7-daemon.service \
      --subst-var-by binary oo7-daemon \
      --subst-var-by libexecdir /run/wrappers/bin \
      --subst-var-by dbus_known_name org.freedesktop.secrets

    ln -s oo7-daemon.service \
      $out/lib/systemd/user/dbus-org.freedesktop.secrets.service

    substitute ${src}/portal/data/oo7-portal.service.in \
      $out/lib/systemd/user/oo7-portal.service \
      --subst-var-by dbus_name org.freedesktop.impl.portal.desktop.oo7 \
      --subst-var-by bin_name oo7-portal \
      --subst-var-by libexecdir $out/bin

    ln -s oo7-portal.service \
      $out/lib/systemd/user/dbus-org.freedesktop.impl.portal.desktop.oo7.service

    # --- dbus session activation file for the portal backend ---
    substitute ${src}/portal/data/org.freedesktop.impl.portal.desktop.oo7.service.in \
      $out/share/dbus-1/services/org.freedesktop.impl.portal.desktop.oo7.service \
      --subst-var-by dbus_name org.freedesktop.impl.portal.desktop.oo7

    # --- portal registration ---
    substitute ${src}/portal/data/oo7-portal.portal.in \
      $out/share/xdg-desktop-portal/portals/oo7.portal \
      --subst-var-by dbus_name org.freedesktop.impl.portal.desktop.oo7

    substitute ${src}/portal/data/oo7-portal.desktop.in \
      $out/share/applications/oo7-portal.desktop \
      --subst-var-by bin_name oo7-portal \
      --subst-var-by libexecdir $out/bin
  '';

  meta = with lib; {
    description = "Secret Service provider: oo7-daemon (org.freedesktop.secrets), secret portal backend and CLI";
    homepage = "https://github.com/linux-credentials/oo7";
    license = licenses.mit;
    platforms = platforms.linux;
    mainProgram = "oo7-cli";
  };
}
