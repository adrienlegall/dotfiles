# Terminal dotfiles

Portable terminal configuration for WSL with Homebrew:

- Fish, Starship, and Zoxide
- Zellij
- Neovim
- Bat
- Git defaults and aliases
- OpenCode preferences and Ponytail

## Install

```sh
git clone https://github.com/adrienlegall/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```

The installer backs up existing `~/.config/fish`, `~/.config/nvim`,
`~/.config/zellij/config.kdl`, `~/.config/starship.toml`, and `~/.gitconfig`
files with a `.old` suffix. It also links the OpenCode configuration files.
It does not change the default login shell.
