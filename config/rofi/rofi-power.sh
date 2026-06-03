#!/bin/bash

# Options
shutdown="  Shutdown"
reboot="  Reboot"
lock="  Lock Session"

# Get choice from rofi
choice=$(echo -e "$shutdown\n$reboot\n$lock" | rofi -dmenu -i -p " Power Menu " -theme ~/.config/rofi/themes/rounded-nord-dark.rasi)

# Execute action based on choice
case "$choice" in
    "$shutdown")
        systemctl poweroff
        ;;
    "$reboot")
        systemctl reboot
        ;;
    "$lock")
        # Triggers your current lockscreen engine
        loginctl lock-session
        ;;
esac
