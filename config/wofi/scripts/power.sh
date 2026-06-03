#!/bin/bash

# Define the options to display
CHOSEN=$(printf "🔒 Lock\n🔄 Reboot\n🛑 Shutdown\n💤 Suspend\n🚪 Log Out" | wofi --dmenu --prompt "System Session Options..." --width 300 --height 250)

# Execute system commands based on selection
case "$CHOSEN" in
    *"Lock")
        # Triggers your native screen lock script
        ~/.config/mango/lock.sh
        ;;
    *"Reboot")
        systemctl reboot
        ;;
    *"Shutdown")
        systemctl poweroff
        ;;
    *"Suspend")
        systemctl suspend
        ;;
    *"Log Out")
        # Gracefully terminates the MangoWM compositor session
        mmsg -s -d quit
        ;;
esac
