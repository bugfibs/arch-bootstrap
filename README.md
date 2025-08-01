# Arch Linux i3 Desktop Automation

Automated setup for a complete i3 desktop environment on Arch Linux using Ansible.

## Features

- **i3 window manager** with ly display manager
- **Polybar** status bar with custom configuration
- **Alacritty** terminal with rofi app launcher
- **Development tools** (vim, neovim, git, base-devel)
- **Essential applications** (Firefox, thunar file manager)
- **Screenshot tools** (flameshot, maim with keybindings)
- **Compositor effects** (picom) and notifications (dunst)
- **Personal dotfiles** deployed automatically

## Quick Start

On a fresh Arch Linux installation:

```bash
curl -sSL https://raw.githubusercontent.com/bugfibs/arch-bootstrap/main/bootstrap.sh | bash
```

This will:
1. Install Ansible and dependencies
2. Download and run the complete setup playbook
3. Deploy your dotfiles from GitHub
4. Configure the entire desktop environment

After completion, reboot and select **i3** session in the ly login manager.

## Manual Installation

If you prefer to run the playbook manually:

```bash
# Install dependencies
sudo pacman -S ansible git openssh

# Clone repository
git clone https://github.com/bugfibs/arch-bootstrap.git
cd arch-bootstrap

# Run playbook
ansible-playbook -i inventory.yml production-i3-setup.yml --ask-become-pass
```

## Post-Installation Steps

### AUR Helper and Fonts

The playbook doesn't install AUR packages due to complexity. After setup, install manually:

```bash
# Install yay AUR helper
cd /tmp
git clone https://aur.archlinux.org/yay.git
cd yay
makepkg -si

# Install FiraCode Nerd Font (or your preferred font)
yay -S ttf-firacode-nerd

# Restart i3 to apply font changes
# Super+Shift+R (or Alt+Shift+R depending on your config)
```

### Keybindings

Default keybindings (adjust modifier key as needed):
- **Super+Enter** - Terminal (alacritty)
- **Super+d** - App launcher (rofi)
- **Super+1,2,3...** - Switch workspaces
- **PrintScreen** - Screenshot (flameshot GUI)
- **Shift+PrintScreen** - Focused window screenshot

## What's Installed

### Core System
- X11 server with i3 window manager
- ly display manager (auto-login screen)
- Essential fonts (ttf-dejavu as fallback)

### Applications
- **Terminal**: alacritty
- **Browser**: Firefox
- **File Manager**: thunar
- **App Launcher**: rofi
- **Status Bar**: polybar
- **Compositor**: picom
- **Notifications**: dunst
- **Screenshots**: flameshot, maim

### Development Tools
- vim, neovim
- git, base-devel
- curl, wget

### System Utilities
- Network manager applet
- Audio controls (pulseaudio-alsa)
- Brightness control (brightnessctl)
- Media keys (playerctl)

## Customization

Your dotfiles are automatically deployed from: `https://github.com/bugfibs/dotfiles.git`

To customize:
1. Fork this repository
2. Update the dotfiles repository URL in `production-i3-setup.yml`
3. Modify package lists as needed
4. Add or remove configuration steps

## Troubleshooting

### Display Issues in VMs
If running in a virtual machine, you may experience:
- Delayed text rendering
- Refresh issues

These are VM-specific and won't occur on real hardware.

### Missing Keybindings
Check your i3 config modifier key:
- `set $mod Mod4` (Super/Windows key)
- `set $mod Mod1` (Alt key - useful for VMs)

### Package Conflicts
The playbook removes existing `.bashrc` and `.config/i3/` files before deploying dotfiles to prevent conflicts.

## Repository Structure

```
arch-bootstrap/
├── bootstrap.sh              # One-command setup script
├── production-i3-setup.yml   # Main Ansible playbook
├── inventory.yml             # Localhost inventory
├── README.md                 # This file
└── examples/
    └── remote-inventory.yml  # For deploying to remote machines
```

## License

MIT License - Feel free to fork and customize for your needs.
