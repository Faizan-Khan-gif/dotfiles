#!/bin/bash

# ===================================================================
# ========= GLOBAL DARK ENVIRONMENT OVERRIDES =======================
# ===================================================================
export QT_QPA_PLATFORMTHEME=gtk2
export QT_STYLE_OVERRIDE=Adwaita-Dark
export GTK_THEME=Adwaita-dark
export COLOR_SCHEME=prefer-dark

# ===================================================================
# ========= ALPHONSO THEME CONFIGURATION ============================
# ===================================================================
ALPHONSO_DIR="$HOME/.config/alphonso"
CURRENT_THEME_FILE="$ALPHONSO_DIR/.current-theme"
CURRENT_WALLPAPER_FILE="$ALPHONSO_DIR/.current-wallpaper"

# Get saved theme (default to Alphonso if none exists)
if [ -f "$CURRENT_THEME_FILE" ]; then
    THEME=$(cat "$CURRENT_THEME_FILE")
else
    THEME="Alphonso"
    echo "$THEME" > "$CURRENT_THEME_FILE"
fi

# ===================================================================
# ========= SYSTEM SERVICES & FIXES =================================
# ===================================================================
# Kill existing instances to prevent rogue battery drain threads
killall swww-daemon waybar mako 2>/dev/null

# Fedora Polkit Fix (Prevents UI Permission Denied errors)
if [ -f "/usr/libexec/polkit-gnome-authentication-agent-1" ]; then
    /usr/libexec/polkit-gnome-authentication-agent-1 &
elif [ -f "/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1" ]; then
    /usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1 &
fi

# Notification Daemon
mako &

# ===================================================================
# ========= WALLPAPER ENGINE (SWWW) =================================
# ===================================================================
swww-daemon &
sleep 0.5

# Restore last saved wallpaper layout smoothly
if [ -f "$CURRENT_WALLPAPER_FILE" ]; then
    WALLPAPER=$(cat "$CURRENT_WALLPAPER_FILE")
    if [ -f "$WALLPAPER" ]; then
        swww img "$WALLPAPER" --transition-type fade --transition-fps 60 --transition-duration 1 &
    else
        # Fallback to first available wallpaper in theme directory
        WALLPAPER=$(find "$ALPHONSO_DIR/wallpapers/$THEME" -type f \( -iname "*.jpg" -o -iname "*.png" \) | head -n 1)
        [ -n "$WALLPAPER" ] && swww img "$WALLPAPER" &
    fi
else
    WALLPAPER=$(find "$ALPHONSO_DIR/wallpapers/$THEME" -type f \( -iname "*.jpg" -o -iname "*.png" \) | head -n 1)
    [ -n "$WALLPAPER" ] && swww img "$WALLPAPER" &
fi

# ===================================================================
# ========= WAYBAR MANAGEMENT =======================================
# ===================================================================
if [ -f "$ALPHONSO_DIR/waybar/themes/$THEME/style.css" ]; then
    waybar -s "$ALPHONSO_DIR/waybar/themes/$THEME/style.css" >/dev/null 2>&1 &
else
    waybar -s "$ALPHONSO_DIR/waybar/themes/Alphonso/style.css" >/dev/null 2>&1 &
fi

systemctl --user start graphical-session.target

#!/bin/bash
export GTK_THEME=Adwaita:dark
export GTK2_RC_FILES=/usr/share/themes/Adwaita-dark/gtk-2.0/gtkrc
export QT_QPA_PLATFORMTHEME=gtk2
export QT_STYLE_OVERRIDE=Adwaita-Dark
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
