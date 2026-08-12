#!/bin/bash
set -e

echo "==> barchy install starting"

# 1. Base tools
sudo pacman -S --needed --noconfirm base-devel git stow

# 2. AUR helper (paru) if missing
if ! command -v paru &> /dev/null; then
    echo "==> Installing paru"
    git clone https://aur.archlinux.org/paru.git /tmp/paru
    (cd /tmp/paru && makepkg -si --noconfirm)
fi

# 3. Install official packages
echo "==> Installing official packages"
sudo pacman -S --needed --noconfirm - < packages/pkglist.txt

# 4. Install AUR packages
echo "==> Installing AUR packages"
paru -S --needed --noconfirm - < packages/aurlist.txt

# 5. Stow dotfiles
echo "==> Stowing dotfiles"
stow zsh nvim dunst git plank rofi

# 6. Restore XFCE config (copied, not stowed)
echo "==> Restoring XFCE config"
mkdir -p ~/.config
cp -r xfce4/.config/xfce4 ~/.config/xfce4

# 7. Restore LightDM config (system-wide)
echo "==> Restoring LightDM config"
sudo cp lightdm/lightdm.conf /etc/lightdm/lightdm.conf
[ -f lightdm/lightdm-gtk-greeter.conf ] && sudo cp lightdm/lightdm-gtk-greeter.conf /etc/lightdm/lightdm-gtk-greeter.conf

# 8. Enable LightDM
sudo systemctl enable lightdm

echo "==> Done. Reboot to land on your restored XFCE session."
