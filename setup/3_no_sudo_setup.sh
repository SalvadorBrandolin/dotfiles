#!/bin/zsh

set -e

source "$(dirname -- "$0")/common.sh"

print_title "Installing no root dependencies"

# Install kitty
echo -e "${green}Installing Kitty...${normal}"

curl -L https://sw.kovidgoyal.net/kitty/installer.sh | sh /dev/stdin

# pipx: fortran things mainly
echo -e "${green}Installing pipx packages...${normal}"

packages=( fortls findent flinter ford fypp fpm )
    
for package in ${packages[@]}; do
    pipx install $package --force
done

# oh-my-zsh
# Prevent it from opening a new interactive shell
echo -e "${green}Installing Oh-My-Zsh...${normal}"

export ZSH="$ZDOTDIR/ohmyzsh"
export RUNZSH=no
export CHSH=no
export KEEP_ZSHRC=yes

sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

ask_reboot sudo reboot
