#!/usr/bin/env bash
# Bitwarden vault backup: encrypted export -> cloud via rclone.
# Secrets live in ~/.config/bitwarden-backup/env (chmod 600, NOT in this repo):
#   BW_CLIENTID=...        # web vault -> Settings -> Security -> API key
#   BW_CLIENTSECRET=...
#   BW_MASTER=...          # master password (used only to unlock, via env)
#   BW_EXPORT_PASS=...     # password protecting exported file (store offline too!)
#   BW_RCLONE_REMOTE=...   # rclone remote, e.g. drive:bitwarden-backups
set -euo pipefail

ENV_FILE="$HOME/.config/bitwarden-backup/env"
if [[ ! -r "$ENV_FILE" ]]; then
  echo "bw-backup: $ENV_FILE missing — skipping" >&2
  exit 0
fi
set -a; source "$ENV_FILE"; set +a

OUT="$HOME/.local/share/bitwarden-backups"
LOG="$HOME/.local/state/bw-backup.log"
mkdir -p "$OUT" "$(dirname "$LOG")"

{
  bw login --apikey
  export BW_SESSION
  BW_SESSION=$(bw unlock --passwordenv BW_MASTER --raw)

  bw sync
  bw export --format encrypted_json --password "$BW_EXPORT_PASS" \
    --output "$OUT/bw-$(date +%F).enc.json"

  rclone copy "$OUT" "$BW_RCLONE_REMOTE" --checksum

  bw logout || true
} >>"$LOG" 2>&1

# keep last 14 local copies
ls -t "$OUT"/bw-*.enc.json 2>/dev/null | tail -n +15 | xargs -r rm --

echo "$(date -Is) bw-backup: done" >>"$LOG"
