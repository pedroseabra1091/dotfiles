#!/usr/bin/env bash

source "$(dirname "$0")/../lib/helpers.sh"

dotfiles_dir="$(cd "$(dirname "$0")/.." && pwd)"

xecho_info "opencode" "Symlink cli.json to OpenCode"
mkdir -p ~/.config/opencode
ln -shf "$dotfiles_dir/opencode/cli.json.symlink" ~/.config/opencode/cli.json
