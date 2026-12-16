#!/bin/bash

set -euo pipefail

if (( EUID == 0 )); then
    echo "Run this script as a regular user, without sudo." >&2
    exit 1
fi

setup_dir=$(cd -- "$(dirname -- "$0")" && pwd)

source "$setup_dir/common.sh"



print_title "PPAs"

# deathsnakes
sudo add-apt-repository -y ppa:deadsnakes/ppa

sudo apt-get update
sudo apt-get install -y python3.{10,11,12,13} python3.{10,11,12,13}-venv python3.{10,11,12,13}-dev


print_title "Installing apt dependencies"

# Little update
sudo apt-get upgrade -y

# Install package manager programs
mapfile -t packages < "$setup_dir/requirements.txt"
sudo apt-get install -y "${packages[@]}"

# Zotero
wget -qO- https://raw.githubusercontent.com/retorquere/zotero-pkg/master/install.sh | sudo bash
sudo apt-get update
sudo apt-get install -y zotero


print_title "Installing flatpak dependencies"

# flatpak packages
flatpak --user remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
flatpak --user update
flatpak --user install -y flathub com.stremio.Stremio
flatpak --user install -y flathub org.libretro.RetroArch
flatpak --user install -y flathub com.yacreader.YACReader

ask_reboot sudo reboot
