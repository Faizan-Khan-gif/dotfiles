#!/bin/bash
clear
tput civvis

echo -e "\n\n\n\n"
echo -e "   \033[1;33m🔒 SYSTEM LOCKED\033[0m"
echo -e "   -----------------------"
echo -e "   User: faizankhan"
echo -e ""

while true; do
    read -s -p "   Password: " pass
    echo ""
    
    if echo "$pass" | sudo -S true 2>/dev/null; then
        echo -e "\n   \033[1;32m✓ Access Granted.\033[0m"
        tput cnorm
        exit 0
    else
        echo -e "   \033[1;31m✗ Invalid Password. Try again.\033[0m\n"
    fi
done
