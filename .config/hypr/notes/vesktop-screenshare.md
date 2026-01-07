# Vesktop Screen Sharing Setup

## What was configured

### 1. Installed missing package
```
sudo pacman -S xdg-desktop-portal-gtk
```

### 2. Added environment variables to hyprland.conf
```
env = XDG_CURRENT_DESKTOP,Hyprland
env = XDG_SESSION_TYPE,wayland
env = XDG_SESSION_DESKTOP,Hyprland
env = QT_QPA_PLATFORM,wayland
env = GDK_BACKEND,wayland,x11
env = SDL_VIDEODRIVER,wayland
env = CLUTTER_BACKEND,wayland
```

### 3. Created custom Vesktop desktop entry
Location: `~/.local/share/applications/vesktop.desktop`

Flags added:
- `--enable-features=UseOzonePlatform,WebRTCPipeWireCapturer`
- `--ozone-platform=wayland`

## To test

1. Log out and back in (or reboot) for env vars to take effect
2. Launch Vesktop from app launcher (uses new flags)
3. Start a screen share in Discord
4. You should see the xdg-desktop-portal picker to select window/screen

## Troubleshooting

If screen share doesn't work:

```bash
# Check portal is running
systemctl --user status xdg-desktop-portal-hyprland

# Restart portals
systemctl --user restart xdg-desktop-portal-hyprland
systemctl --user restart xdg-desktop-portal

# Check pipewire
systemctl --user status pipewire wireplumber

# Test portal manually
/usr/lib/xdg-desktop-portal -r
```

## Required packages
- xdg-desktop-portal-hyprland (installed)
- xdg-desktop-portal-gtk (installed)
- xdg-desktop-portal (installed)
- pipewire (installed)
- wireplumber (installed)
