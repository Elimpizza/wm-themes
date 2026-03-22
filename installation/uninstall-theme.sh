#!/bin/bash
set -e

if [ $# -ne 2 ]; then
  echo "Usage: $0 <theme-name> <wm>"
  exit 1
fi

THEME="$1"
WM="$2"

WRAPPER="/usr/local/bin/${WM}-${THEME}"
DESKTOP="/usr/share/wayland-sessions/${WM}-${THEME}.desktop"

echo "Uninstalling session:"
echo "  Theme : $THEME"
echo "  WM    : $WM"

# Remove wrapper

if [ -f "$WRAPPER" ]; then
  sudo rm "$WRAPPER"
  echo "Removed wrapper: $WRAPPER"
else
  echo "Wrapper not found: $WRAPPER (skipping)"
fi

# Remove Wayland session

if [ -f "$DESKTOP" ]; then
  sudo rm "$DESKTOP"
  echo "Removed desktop entry: $DESKTOP"
else
  echo "Desktop entry not found: $DESKTOP (skipping)"
fi

echo "Session ($WM, $THEME) uninstalled."

