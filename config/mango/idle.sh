#!/bin/sh

swayidle -w \
    timeout 300 '~/.config/mango/lock.sh' \
    timeout 600 'wlopm --off "*"' \
    resume 'wlopm --on "*"' \
    before-sleep '~/.config/mango/lock.sh'
