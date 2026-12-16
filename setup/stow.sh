#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "$0")/.."
repo=$(pwd -P)
home=$(realpath -e -- "${HOME:?}")
[[ "$home" != / && "$repo" != "$home" && "$home" != "$repo/"* ]] || exit 1

# Let Stow apply its ignore rules before touching HOME.
tmp=$(mktemp -d /tmp/dotfiles.XXXXXXXX)
trap 'rm -rf -- "$tmp"' EXIT
preview="$tmp/tree"
mkdir "$preview"
stow --target="$preview" .
find "$preview" -mindepth 1 -print0 > "$tmp/paths"

# Visit parents first so we never delete through a directory symlink.
while IFS= read -r -d '' entry; do
    relative=${entry#"$preview/"}
    target="$home/$relative"
    if [[ -L "$target" ]]; then
        if [[ -L "$entry" && "$target" -ef "$repo/$relative" ]]; then
            continue
        fi
    elif [[ ! -e "$target" || ( -d "$target" && ! -L "$entry" ) ]]; then
        continue
    fi

    # Never delete the checkout or a directory containing it.
    [[ "$repo" != "$target" && "$repo" != "$target/"* ]] || exit 1
    printf 'Replacing %s\n' "$target"
    rm -rf -- "$target"
done < "$tmp/paths"

stow --target="$home" .
