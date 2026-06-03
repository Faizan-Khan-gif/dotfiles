#!/bin/bash

# 1. System Session & Theme Configuration
systemctl --user daemon-reload
systemctl --user start mango-session.target
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
export GTK_THEME=Adwaita:dark

# 2. Idle & Screen Locker Daemon (Launched in background so it doesn't block)
swayidle -w \
    timeout 1800 'swaylock -f' \
    timeout 600 'wlopm --off "*"' \
    resume 'wlopm --on "*"' >/dev/null 2>&1 &

# 3. Clean Wallpaper Daemon Cycle
pkill swww-daemon
swww-daemon --format argb >/dev/null 2>&1 &

# 4. Wait 1 second for socket initialization, then paint the PNG
sleep 1
swww img "$HOME/Pictures/Wallpapers/clearing.png" >/dev/null 2>&1 &

# 5. Intelligent Wayland Idle Inhibitor Loop (Fedora Native PipeWire)
while true; do
    # Check if audio is actively running using native wpctl
    if wpctl status 2>/dev/null | grep -q "\*.*\[running\]"; then
        # Reset swayidle timer cleanly if media is playing
        wlr-randr --output eDP-1 --toggle 2>/dev/null || true
    fi
    sleep 240
done &

# Phir iske neeche tumhara baqi ka code aur Waybar automatically chal parega!
pkill -9 waybar
sleep 0.5
waybar >/dev/null 2>&1 &

# 5.1  Standard Swayidle fallback (Locks screen if actually idle for 15 mins instead of 5)
pkill swayidle
swayidle -w \
    timeout 900 'swaylock -f' \
    timeout 1200 'wlopm --off "*"' \
    resume 'wlopm --on "*"' >/dev/null 2>&1 &

# 6. Launch Status Bar Panel
pkill waybar
waybar >/dev/null 2>&1 &
