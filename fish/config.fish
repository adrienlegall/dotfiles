if status is-interactive
    if type -q starship
        starship init fish | source
    end
    if type -q zoxide
        zoxide init fish | source
    end
end

set -gx EDITOR nvim
set -gx VISUAL nvim
fish_add_path "$HOME/.local/bin"
