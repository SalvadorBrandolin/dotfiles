#!/bin/zsh

set -e

# ohmyzsh plugins
plugins_dir="${ZSH_CUSTOM:?ZSH_CUSTOM is not set}/plugins"
mkdir -p -- "$plugins_dir"

for plugin in zsh-syntax-highlighting zsh-autosuggestions; do
    destination="$plugins_dir/$plugin"
    if [[ -f "$destination/$plugin.plugin.zsh" ]]; then
        echo "Already installed: $plugin"
        continue
    fi
    git clone "https://github.com/zsh-users/$plugin.git" "$destination"
done

# xdg ninja
git clone https://github.com/b3nj5m1n/xdg-ninja.git ~/.local/bin/xdg-ninja

# My code (clone manually the thing you want)
mkdir -p ~/code

git clone git@github.com:ipqa-research/ugropy.git ~/code/ugropy
git clone https://github.com/ipqa-research/yaeos ~/code/yaeos
