#!/bin/bash
# Create a desktop entry that opens a URL as a PWA-style app window.
# Usage: pwa-desktop.sh <name> <url> [browser]
#   browser: brave (default), chrome, chromium
set -euo pipefail

name="${1:?usage: pwa-desktop.sh <name> <url> [brave|chrome|chromium]}"
url="${2:?usage: pwa-desktop.sh <name> <url> [brave|chrome|chromium]}"
browser="${3:-brave}"

desktop_dir="$HOME/.local/share/applications"
mkdir -p "$desktop_dir"
file="$desktop_dir/pwa-${name,,}.desktop"

case "$browser" in
  brave)   bin="brave" ;;
  chrome)  bin="google-chrome-stable" ;;
  chromium) bin="chromium-browser" ;;
  *) echo "unknown browser: $browser" >&2; exit 1 ;;
esac

cat > "$file" <<EOF
[Desktop Entry]
Name=$name
Comment=$url
Exec=$bin --app="$url" %U
Type=Application
Terminal=false
Categories=Network;
EOF

chmod +x "$file"
update-desktop-database "$desktop_dir" 2>/dev/null || true
echo "created $file"
