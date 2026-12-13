#!/bin/sh
# dmenu custom launchers for apps
# This menu opens with mod+i

# List of custom launchers:
apps_list="Stremio
RetroArch
YACReader
"


o=$(echo "$apps_list" | dmenu -i -fn "Liberation Mono Bold")

case "$o" in
	"Stremio") flatpak run com.stremio.Stremio ;;
	"RetroArch") flatpak run org.libretro.RetroArch ;;
	"YACReader") flatpak run com.yacreader.YACReader ;;
esac
