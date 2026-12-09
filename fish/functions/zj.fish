function zj --description "Attach to or recreate the main Zellij session"
    set -l sessions (zellij list-sessions --no-formatting)
    set -l list_status $status
    if test $list_status -ne 0
        zellij attach --create main
        return $status
    end

    if string match -q -r '^main .*EXITED' -- $sessions
        zellij delete-session main
        set -l delete_status $status
        if test $delete_status -ne 0
            return $delete_status
        end
        zellij --session main
    else if string match -q -r '^main( |$)' -- $sessions
        zellij attach main
    else
        zellij --session main
    end
end
