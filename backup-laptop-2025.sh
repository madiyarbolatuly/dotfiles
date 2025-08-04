#!/bin/bash

set -e

REPO_DIR=~/dotfiles
CONFIG_DIR=$REPO_DIR/.config

echo "🔁 Backing up dotfiles to $REPO_DIR..."

rm -rf $CONFIG_DIR
mkdir -p $CONFIG_DIR

# ✅ Only important files
cp ~/.zshrc $REPO_DIR/
cp ~/.bashrc $REPO_DIR/
cp ~/.gitconfig $REPO_DIR/ 2>/dev/null || true
cp ~/.config/starship.toml $CONFIG_DIR/ 2>/dev/null || true

# ✅ Clean configs
rsync -av --exclude=".git" ~/.config/hypr/ $CONFIG_DIR/hypr/
rsync -av --exclude=".git" ~/.config/kitty/ $CONFIG_DIR/kitty/
rsync -av --exclude=".git" ~/.config/waybar/ $CONFIG_DIR/waybar/
rsync -av --exclude=".git" ~/.config/nvim/ $CONFIG_DIR/nvim/

echo "✅ Backup done."

