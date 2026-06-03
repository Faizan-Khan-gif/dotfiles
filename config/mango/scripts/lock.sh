#!/bin/bash
# 1. Take a clean snapshot of the desk to use as a background fallback
# (Or change this path to point to a dark cyberpunk wallpaper!)
BACKGROUND_COLOR="#11111b"

# 2. Trigger a secure, dark Rofi prompt that demands your system password
PASSWORD=$(rofi -dmenu -password -p "🔒 Enter Password:" -theme-str 'window { background-color: #11111b; border: 2px solid #c9b890; border-radius: 8px; padding: 30px; width: 30%; } entry { text-color: #c9b890; }')

# 3. Check the password using standard local authentication
if echo "$PASSWORD" | sudo -S true 2>/dev/null; then
    exit 0
else
    # Wrong password? Hit them with an error and relock immediately
    rofi -e "❌ Access Denied" -theme-str 'window { background-color: #11111b; text-color: #f38ba8; }'
    ~/.config/mango/scripts/lock.sh
fi
