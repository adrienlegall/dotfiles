# Terminal dotfiles

Portable terminal configuration for WSL and Debian-based Linux:

- Fish, Starship, and Zoxide
- Zellij
- Neovim
- Bat
- Git defaults and aliases

## Install

```sh
git clone https://github.com/adrienlegall/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```

The installer backs up existing `~/.config/fish`, `~/.config/nvim`,
`~/.config/zellij/config.kdl`, `~/.config/starship.toml`, and `~/.gitconfig`
files with a `.old` suffix.
It does not change the default login shell.

Starship is optional. Install it separately if it is not already available:

```sh
curl -sS https://starship.rs/install.sh | sh
```
