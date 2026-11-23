#!/bin/bash
# Install flatpak apps for a profile from flathub.
# Usage: ./modules/flatpak/install.sh [personal|work]
set -euo pipefail

PROFILE="${1:-personal}"

case "$PROFILE" in
  personal)
    APPS=(app.zen_browser.zen app.organicmaps.desktop)
    ;;
  work)
    APPS=()
    ;;
  *)
    echo "unknown profile: $PROFILE (expected personal|work)" >&2
    exit 1
    ;;
esac

# system-wide (all users), like GNOME Software on Fedora
sudo flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
sudo flatpak update

for app in "${APPS[@]}"; do
  if flatpak info "$app" >/dev/null 2>&1; then
    echo "already installed: $app"
  else
    echo "installing: $app"
    sudo flatpak install --noninteractive flathub "$app"
  fi
done

echo "--- flatpak list --app ---"
flatpak list --app
