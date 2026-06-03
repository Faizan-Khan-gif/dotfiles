#!/usr/bin/env bash

WALL_DIR="$HOME/Pictures/Wallpapers"

cd "$WALL_DIR" || exit

FILES=$(printf "%s\n" *)
CLEAN_FILES=$(echo "$FILES" | grep -E -i "\.(jpg|jpeg|png|webp)$")

if [ -z "$CLEAN_FILES" ]; then
    notify-send "Wallpaper Error" "No valid images!" > /dev/null 2>&1
    exit 1
fi

CHOICE=$(echo "$CLEAN_FILES" | wofi --dmenu --prompt "Select Wallpaper 🎨" --width 400 --height 350)

if [ -n "$CHOICE" ]; then
    # Swapped 'bezier' for a high-performance 60FPS fluid center-wave
    swww img "$WALL_DIR/$CHOICE" \
        --transition-type "wave" \
        --transition-angle 45 \
        --transition-step 90 \
        --transition-fps 60 \
        --transition-duration 1.2
fi
