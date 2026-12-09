#!/usr/bin/env bash
set -euo pipefail

repo="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

if ! command -v brew >/dev/null 2>&1; then
    echo "Homebrew is required: https://brew.sh" >&2
    exit 1
fi

brew install bat fish fzf git neovim ripgrep starship zellij zoxide

mkdir -p "$HOME/.config" "$HOME/.config/zellij" "$HOME/.config/opencode"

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
link_config "$repo/opencode/opencode.json" "$HOME/.config/opencode/opencode.json"
link_config "$repo/opencode/cli.json" "$HOME/.config/opencode/cli.json"

echo "Installed terminal configuration from $repo."
echo "Start Fish with: fish"
