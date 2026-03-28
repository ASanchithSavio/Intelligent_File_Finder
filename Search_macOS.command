#!/bin/zsh
# macOS Optimized Search GUI

while true; do
    target=$(osascript -e 'text returned of (display dialog "Where to Search? (e.g. Downloads, Desktop, or leave blank):" default answer "")' 2>/dev/null)
    [ -z "$target" ] && exit 0
    keyword=$(osascript -e 'text returned of (display dialog "Keyword to Find:" default answer "")' 2>/dev/null)
    [ -z "$keyword" ] && exit 0

    SEARCH_PATH="."
    if [[ "$target" == "Downloads" ]] || [[ "$target" == "Desktop" ]] || [[ "$target" == "Documents" ]]; then
        SEARCH_PATH="$HOME/$target"
    elif [ -d "$target" ]; then
        SEARCH_PATH="$target"
    fi

    echo -e "\033[0;36mSearching for '$keyword' in $SEARCH_PATH...\033[0m"
    find "$SEARCH_PATH" -maxdepth 15 \( -name ".git" -o -name "node_modules" \) -prune -o -iname "*$keyword*" -print | while read -r line; do
        echo -e " \033[0;32m[FOUND]\033[0m $line"
    done
    
    confirm=$(osascript -e 'button returned of (display dialog "Search Finished. Search again?" buttons {"No", "Yes"} default button "Yes")' 2>/dev/null)
    [[ "$confirm" == "No" ]] && exit 0
done
