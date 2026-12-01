#!/bin/sh
# Cycle through the wallpapers in the wallpapers folder.
wallpapers="$HOME/dotfiles/wallpapers"

# Current wallpaper, as recorded by feh in ~/.fehbg.
current=$(sed -n 's/^.*--bg-fill //p' "$HOME/.fehbg" 2>/dev/null | sed 's/[[:space:]]*$//')
current=${current#\'}; current=${current%\'}
current=${current#\"}; current=${current%\"}

next=""
found=""
for f in "$wallpapers"/*.jpg; do
    [ -e "$f" ] || continue
    if [ -z "$current" ] || [ -n "$found" ]; then
        next="$f"
        break
    fi
    [ "$f" = "$current" ] && found=1
done

# Current wallpaper is the last one (or unknown): wrap around to the first.
if [ -z "$next" ]; then
    for f in "$wallpapers"/*.jpg; do
        [ -e "$f" ] || continue
        next="$f"
        break
    done
fi

[ -n "$next" ] && feh --bg-fill "$next"
