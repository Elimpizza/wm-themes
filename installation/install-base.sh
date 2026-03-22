if ! grep -q "^\[multilib\]" /etc/pacman.conf; then
  sudo sed -i '/^\#\[multilib\]/,/^#Include/s/^#//' /etc/pacman.conf
  sudo pacman -Syu
fi

sudo pacman -Syu --needed niri xdg-desktop-portal xdg-desktop-portal-gtk xdg-desktop-portal-gnome polkit-gnome neovim firefox ttf-jetbrains-mono-nerd greetd greetd-tuigreet foot cmatrix fastfetch waybar steam qt6-wayland xorg-xwayland xwayland-satellite bluez bluez-utils blueman bluetui vulkan-radeon lib32-vulkan-radeon cava base-devel git xournalpp nvidia-dkms nvidia-utils lib32-nvidia-utils linux-headers nvidia-prime grim slurp cliphist wl-clipboard nvtop kooha

sudo dkms autoinstall || true

sudo mkdir -p /etc/greetd

sudo tee /etc/greetd/config.toml >/dev/null <<'EOF'
[terminal]
vt=1

[default_session]
command = "tuigreet --cmd niri-session"
user = "greeter"
EOF

sudo systemctl enable greetd

build_aur_helper() {
  local name="$1"

  if command -v "$name" >/dev/null 2>&1; then
    echo "$name already installed, skipping."
    return
  fi

  tmpdir="$(mktemp -d)"
  git clone "https://aur.archlinux.org/${name}.git" "$tmpdir/$name"
  (
    cd "$tmpdir/$name"
    makepkg -si --noconfirm
  )
  rm -rf "$tmpdir"
}

build_aur_helper yay
