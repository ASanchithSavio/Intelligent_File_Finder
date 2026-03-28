#!/bin/bash
# Linux Optimized Search GUI using Zenity

while true; do
    target=$(zenity --entry --title="Step 1: Location" --text="Folder to Search (e.g. Downloads, Desktop, or leave blank):" 2>/dev/null)
    [ $? -ne 0 ] && exit 0
    keyword=$(zenity --entry --title="Step 2: Keyword" --text="Keyword to Find:" 2>/dev/null)
    [ $? -ne 0 ] && exit 0

    SEARCH_PATH="."
    if [[ "$target" == "Downloads" ]] || [[ "$target" == "Desktop" ]] || [[ "$target" == "Documents" ]]; then
        SEARCH_PATH="$HOME/$target"
    elif [ -d "$target" ]; then
        SEARCH_PATH="$target"
    fi

    echo -e "Searching for '$keyword' in $SEARCH_PATH..."
    find "$SEARCH_PATH" -maxdepth 15 \( -name ".git" -o -name "node_modules" \) -prune -o -iname "*$keyword*" -print | while read -r line; do
        echo -e "[FOUND] $line"
    done
    
    zenity --question --title="Search Finished" --text="Do you want to search again?" --ok-label="Yes" --cancel-label="No" 2>/dev/null
    [ $? -ne 0 ] && exit 0
done
