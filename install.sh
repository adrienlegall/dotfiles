#!/usr/bin/env bash
set -euo pipefail

repo="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

sudo apt update
sudo apt install -y bat fish fzf git neovim ripgrep zellij zoxide

mkdir -p "$HOME/.config" "$HOME/.config/zellij"

link_config() {
    local source="$1" target="$2"
    if [[ -e "$target" && ! -L "$target" ]]; then
        mv "$target" "$target.old"
    fi
    ln -sfn "$source" "$target"
}

link_config "$repo/fish" "$HOME/.config/fish"
link_config "$repo/nvim" "$HOME/.config/nvim"
link_config "$repo/zellij/config.kdl" "$HOME/.config/zellij/config.kdl"
link_config "$repo/starship.toml" "$HOME/.config/starship.toml"
link_config "$repo/gitconfig" "$HOME/.gitconfig"

echo "Installed terminal configuration from $repo."
echo "Start Fish with: fish"
