#!/usr/bin/env bash
# Install or remove auto-timezone for the current user.
#   ./install.sh            install and start
#   ./install.sh --remove   stop and remove
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
bin="$HOME/.local/bin/auto-timezone"
units="$HOME/.config/systemd/user"

if [[ "${1:-}" == "--remove" ]]; then
  systemctl --user disable --now auto-timezone.service 2>/dev/null || true
  rm -f "$bin" "$units/auto-timezone.service"
  rm -rf "${XDG_STATE_HOME:-$HOME/.local/state}/auto-timezone"
  systemctl --user daemon-reload
  echo "Removed."
  exit 0
fi

mkdir -p "$(dirname "$bin")" "$units"
ln -sfn "$here/bin/auto-timezone" "$bin"
ln -sfn "$here/systemd/auto-timezone.service" "$units/auto-timezone.service"
systemctl --user daemon-reload
systemctl --user enable --now auto-timezone.service
echo "Installed."
