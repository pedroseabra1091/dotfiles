#!/usr/bin/env bash

source "$(dirname "$0")/../lib/helpers.sh"

dotfiles_dir="$(cd "$(dirname "$0")/.." && pwd)"

xecho_info "rex" "Symlink init.lua to Rex"
mkdir -p ~/.config/rex
ln -shf "$dotfiles_dir/rex/init.lua.symlink" ~/.config/rex/init.lua

if command -v rex >/dev/null 2>&1; then
  xecho_info "rex" "Reload Rex config"
  rex config reload
fi
