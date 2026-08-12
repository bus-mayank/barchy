# barchy

Personal Arch Linux + XFCE dotfiles, managed with GNU Stow.

## Fresh install usage

```bash
git clone https://github.com/<your-username>/barchy.git ~/barchy
cd ~/barchy
./install.sh
```

Then reboot.

## What's included
- zsh config
- Neovim config (lazy.nvim setup)
- dunst notifications
- Plank dock
- rofi
- Full XFCE panel/desktop layout (xfconf)
- LightDM config
- Full package list (official + AUR)

## Structure
Each top-level folder is a stow package mirroring `$HOME`. `xfce4/` and `lightdm/` are handled by `install.sh` directly (copied, not stowed) since they're either live-written config or system-wide files.
