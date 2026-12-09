if not type -q trash
    if type -q trash-put
        alias trash trash-put
    else if type -q gio
        alias trash 'gio trash'
    end
end

alias ll 'ls -lah'
alias la 'ls -A'
