#!/bin/bash

print_workspaces() {
    # Fetch tag states from mmsg quietly
    data=$(mmsg -g -t 2>/dev/null | grep "tag [1-9]")
    
    output=""
    for i in {1..5}; do
        line=$(echo "$data" | grep "tag $i ")
        selected=$(echo "$line" | awk '{print $4}')
        has_apps=$(echo "$line" | awk '{print $5}')
        
        if [ "$selected" -eq 1 ]; then
            output+="$i* "  
        elif [ "$has_apps" -gt 0 ]; then
            output+="$i. "  
        else
            output+="$i  "  
        fi
    done
    
    echo "{\"text\": \"$output\", \"tooltip\": \"MangoWC Workspaces\"}"
}

# Run once at startup
print_workspaces

# ONLY process lines that explicitly contain workspace 'tag' updates
mmsg -w -t 2>/dev/null | grep --line-buffered "tag " | while read -r line; do
    print_workspaces
done
