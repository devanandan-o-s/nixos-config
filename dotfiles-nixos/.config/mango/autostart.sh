#!/usr/bin/env bash
set +e

LOG="$HOME/.cache/mango-autostart.log"
mkdir -p "$HOME/.cache"

exec >>"$LOG" 2>&1

echo "===== Mango autostart: $(date) ====="

# Import Wayland environment
systemctl --user import-environment \
  DISPLAY WAYLAND_DISPLAY \
  XDG_CURRENT_DESKTOP \
  XDG_SESSION_DESKTOP \
  XDG_SESSION_TYPE

dbus-update-activation-environment --systemd \
  WAYLAND_DISPLAY \
  XDG_CURRENT_DESKTOP \
  XDG_SESSION_TYPE

# GTK dark mode
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'

# Clipboard history
if command -v cliphist >/dev/null 2>&1 &&
  command -v wl-paste >/dev/null 2>&1; then
  pkill -x wl-paste
  wl-paste --watch cliphist store &
fi

# Start Noctalia
echo "Starting Noctalia..."
if command -v noctalia >/dev/null 2>&1; then
  noctalia &
else
  echo "ERROR: noctalia executable not found in PATH"
fi

echo "Autostart script completed"
