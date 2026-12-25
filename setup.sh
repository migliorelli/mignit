#!/usr/bin/env bash
set -euo pipefail

pfx="[mignit]"

# no root, makepkg refuses it
if [[ $EUID -eq 0 ]]; then
    echo "$pfx Don't run as sudo." >&2
    exit 1
fi

# install fish shell
sudo pacman -Syu --needed --noconfirm fish

# only change the shell if it isn't fish yet
user="$(id -un)"
if [[ "$(getent passwd "$user" | cut -d: -f7)" != */fish ]]; then
    sudo chsh -s /usr/bin/fish "$user"
fi

# run on fish
dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
exec fish "$dir/setup.fish"
