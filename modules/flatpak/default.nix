# Flatpak apps, per profile. Installed via activation script (home-manager's
# services.flatpak module is not available in our home-manager version).
# Zen browser + Organic Maps come from flathub on the personal profile.
{ pkgs, lib, profile ? "personal", ... }:

let
  flatpakApps = [ ]
    ++ lib.optionals (profile == "personal") [
      "app.zen_browser.zen"
      "app.organicmaps.desktop"
    ];
in
{
  home.packages = [ pkgs.flatpak ];

  # one-time: flathub remote
  home.activation.flatpakFlathub = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if command -v flatpak >/dev/null 2>&1; then
      flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo || true
    fi
  '';

  # install profile apps on switch via the install script
  home.activation.flatpakApps = lib.hm.dag.entryAfter [ "writeBoundary" "flatpakFlathub" ] ''
    if command -v flatpak >/dev/null 2>&1; then
      bash ${./install.sh} ${profile} || true
    fi
  '';
}
