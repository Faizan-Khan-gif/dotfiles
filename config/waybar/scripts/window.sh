#!/bin/bash
# Minimal active window title grepper compatible with tiling window managers
#WINDOW_TITLE=$(swaymsg -t get_tree | jq -r '.. | select(.focused? == true) | .name' 2>/dev/null)
#if [ -z "$WINDOW_TITLE" ] || [ "$WINDOW_TITLE" == "null" ]; then
    echo "Deader Session"
#else
    # Cap string length so it doesn't break the pill layout
    echo "${WINDOW_TITLE:0:30}..."
#fi
