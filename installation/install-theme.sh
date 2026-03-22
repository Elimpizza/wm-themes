#!/bin/bash
set -e

if [ $# -ne 2 ]; then
  echo "Usage: $0 <theme-name> <wm>"
  exit 1
fi

THEME="$1"
WM="$2"

THEME_DIR="$HOME/.config/wm-themes/$THEME/$WM"
WRAPPER="/usr/local/bin/${WM}-${THEME}"
DESKTOP="/usr/share/wayland-sessions/${WM}-${THEME}.desktop"

# Validation

if [ ! -d "$THEME_DIR" ]; then
  echo "Missing theme config directory:"
  echo "  $THEME_DIR"
  echo "Clone or create your dotfiles first."
  exit 1
fi

if ! command -v "$WM" >/dev/null 2>&1; then
  echo "Window manager '$WM' is not installed or not in PATH."
  exit 1
fi

# Wrapper script

sudo tee "$WRAPPER" >/dev/null <<EOF
#!/bin/sh
export XDG_CONFIG_HOME="\$HOME/.config/wm-themes/$THEME"
$(if [ "$WM" = "niri" ]; then echo "exec niri-session"; else echo "exec $WM"; fi)
EOF

sudo chmod +x "$WRAPPER"

# Wayland session entry
sudo tee "$DESKTOP" >/dev/null <<EOF
[Desktop Entry]
Name=$THEME ($WM)
Comment=$WM themed session: $THEME
Exec=$WRAPPER
Type=Application
DesktopNames=$WM
EOF

echo "Installed session:"
echo "  Theme : $THEME"
echo "  WM    : $WM"
echo "  Exec  : $WRAPPER"
