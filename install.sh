#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

bin="$HOME/.local/bin"
conf="$HOME/.config/jarvis"
unit="${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user"
mkdir -p "$bin" "$conf" "$unit" "$HOME/.local/share/jarvis"

install -m755 jarvis "$bin/jarvis"
install -m644 jarvis.service "$unit/jarvis.service"
if [ -f "$conf/config.env" ]; then
  echo "kept existing $conf/config.env"
else
  install -m644 config.example.env "$conf/config.env"
  echo "wrote $conf/config.env"
fi
systemctl --user daemon-reload

cat <<MSG

installed. next:
  1. edit $conf/config.env and set JARVIS_ACTION
  2. jarvis --doctor          # calibrate to your microphone
  3. jarvis --say "Welcome home sir"   # optional spoken reply
  4. systemctl --user enable --now jarvis
MSG
