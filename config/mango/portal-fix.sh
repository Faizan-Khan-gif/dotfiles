#!/bin/bash
# Only start if not already running
if ! pgrep -x "xdg-desktop-portal" > /dev/null; then
    /usr/libexec/xdg-desktop-portal-gnome &
    sleep 2
    /usr/libexec/xdg-desktop-portal &
    sleep 1
fi
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
