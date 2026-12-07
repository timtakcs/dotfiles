#!/usr/bin/env bash
# Symlink configs from this repo into ~/.config, backing up anything already there.
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"
mkdir -p ~/.config
for name in wezterm aerospace; do
  target=~/.config/$name
  if [ -e "$target" ] && [ ! -L "$target" ]; then
    mv "$target" "$target.bak.$(date +%s)"
    echo "Backed up existing $target"
  fi
  ln -sfn "$DIR/$name" "$target"
  echo "Linked $target -> $DIR/$name"
done
