alias gapa='git add --patch'

alias gb="git branch --format='%(HEAD) %(color:yellow)%(refname:short)%(color:reset) - %(contents:subject) %(color:green)(%(committerdate:relative))' --sort=-committerdate"
alias gbv='git branch -v'
alias gbvv='git branch -vv'

function gbp
    set -l base origin/main
    git fetch origin main

    for b in (git for-each-ref --format='%(refname:short)' refs/heads)
        if test "$b" = main
            continue
        end

        # skip protected-ish defaults
        if string match -qr '^(main|master|develop)$' $b
            continue
        end

        # update safety check
        if git cherry $base $b | grep -q '^+'
            continue
        end

        echo "pruning $b"

        git branch -D $b

        if git ls-remote --exit-code --heads origin $b >/dev/null 2>&1
            git push origin --delete $b
        end
    end
end

function gbp_remote
    set -l base origin/main

    git fetch origin main --prune

    set -l to_delete

    for ref in (git for-each-ref --format='%(refname:short)' refs/remotes/origin)
        if test "$ref" = origin/main -o "$ref" = origin/HEAD
            continue
        end

        # skip invalid refs
        if not git show-ref --verify --quiet $ref
            continue
        end

        # DIFF-BASED CHECK (final content equivalence)
        if git diff --quiet $base...$ref
            set to_delete $to_delete $ref
        end
    end

    if test (count $to_delete) -eq 0
        echo "nothing to delete"
        return 0
    end

    echo "branches to delete:"
    for r in $to_delete
        echo "  $r"
    end

    echo ""

    if not status is-interactive
        echo "non-interactive shell abort"
        return 1
    end

    read -P "delete these branches? (y/N) " confirm </dev/tty

    if test "$confirm" != y
        echo aborted
        return 1
    end

    for r in $to_delete
        set -l branch (string replace "origin/" "" $r)

        echo "deleting $r"
        git push origin --delete $branch
    end
end

function gbfc
    git branch -f $argv[1]
    git checkout $argv[1]
end
complete --command gbfc --wraps git

alias gc='git commit -v'
alias gc!='git commit -v --amend'
alias gca='git commit -v -a'
alias gca!='git commit -v -a --amend'
alias gcn='git commit -v --no-edit'
alias gcn!='git commit -v --no-edit --amend'
alias gcan='git commit -v -a --no-edit'
alias gcan!='git commit -v -a --no-edit --amend'

alias gco='git checkout'

alias gd='git diff --color-moved'
alias gdca='git diff --color-moved --cached'
alias gdcw='git diff --color-moved --cached --word-diff'
alias gdw='git diff --color-moved --word-diff'

alias gf='git fetch'
alias gfa='git fetch --all --prune'
alias gfo='git fetch origin --prune'

alias gp='git push'

complete -c gp -a "(git remote)"
complete -c gp -w git

alias gpf!='git push --force'
alias gpf='git push --force-with-lease'

alias grb='git rebase'
alias grba='git rebase --abort'
alias grbc='git rebase --continue'
alias grbi='git rebase -i --autostash --autosquash --update-refs'
alias grbm='git rebase origin/master'
alias grbs='git rebase --skip'

alias grs='git reset'
alias grs1='grs HEAD~1'

alias gsh='git show --color-moved HEAD'
alias gsh1='git show --color-moved HEAD~1'
alias gss='git show --color-moved stash@{0}'
alias gss1='git show --color-moved stash@{1}'
alias gss2='git show --color-moved stash@{2}'
alias gss3='git show --color-moved stash@{3}'
alias gss4='git show --color-moved stash@{4}'

alias gst='git status --short'

alias gsu='git submodule update --init'

alias gwtl='git worktree list'
alias gwtr='git worktree remove .'

function gwta
    if test (count $argv) -eq 0
        echo "Usage: gwta <branch>"
        return 1
    end

    set -l branch $argv[1]
    set -l root (git rev-parse --show-toplevel)
    set -l base (basename $root)

    # find first FREE dirname
    set -l n 1
    while test -e "$root/../$base-$n"
        set n (math $n + 1)
    end
    set -l dirname "$root/../$base-$n"

    echo $dirname # debug
    echo $branch # debug

    command git worktree add "$dirname" "$branch"
    or begin
        echo "Failed to create worktree"
        return 1
    end

    zellij action new-tab --cwd "$dirname"
end

complete -c gwta -f -a "(git branch --all --format='%(refname:short)' | sed 's#^remotes/##')"

function glog --wraps git
    git log --color=always --oneline --decorate --graph $argv
end
alias gloga='glog --all'
alias glogs='glog --branches --tags HEAD'
alias glo='glog | head -10'
alias glogal='watch --color -n 3 -t "git --no-pager log --color=always --oneline --decorate --graph --all"'
alias glogl='watch --color -n 3 -t "git --no-pager log --color=always --oneline --decorate --graph"'
alias glogsl='watch --color -n 3 -t "git --no-pager log --color=always --oneline --decorate --graph --branches --tags HEAD"'

function gstvv
    if not git -C . rev-parse >/dev/null 2>&1
        printf "xxxxxxxxxxxxxxx %s xxxxxxxxxxxxxxx\n" $argv[1]
        return 1
    end

    set -l git_changes (git status --short | wc -l | string trim)
    set -l branches_not_pushed (git branch -vv --color=always | grep -E "ahead|behind")
    set -l branches_no_upstream (git branch -vv --color=always | grep -v "\\[*\\]" | grep -v "backup/")
    set -l branches_gone (git branch -vv --color=always | grep ": gone\\]")
    set -l stash_qty (git stash list | wc -l | string trim)

    if test -n "$argv[1]"
        if test $git_changes -gt 0 -o -n "$branches_not_pushed" -o -n "$branches_no_upstream" -o $stash_qty -gt 0
            printf "=============== %s ===============\n" $argv[1]
        end
    end

    if test $git_changes -gt 0
        printf "\n"
        gst
    end
    if test -n "$branches_not_pushed"
        printf "\n"
        echo $branches_not_pushed
    end
    if test -n "$branches_no_upstream"
        printf "\n"
        echo $branches_no_upstream
    end
    if test -n "$branches_gone"
        printf "\n"
        echo $branches_gone
    end
    if test $stash_qty -gt 0
        printf "\n"
        set_color yellow
        printf "You have %s stash(es)\n" $stash_qty
        set_color normal
    end

    if test $git_changes -gt 0 -o -n "$branches_not_pushed" -o -n "$branches_no_upstream" -o $stash_qty -gt 0
        printf "\n"
    end
end

function gsta
    for d in */
        if test -d $d
            pushd $d >/dev/null
            gstvv $d
            popd >/dev/null
        end
    end
end

function gc_date
    set -gx GIT_COMMITTER_DATE "$argv[1]"
    git commit --date "$argv[1]"
    set -e GIT_COMMITTER_DATE
end

function gc_date_!
    set -gx GIT_COMMITTER_DATE "$argv[1]"
    git commit --date "$argv[1]" --amend
    set -e GIT_COMMITTER_DATE
end

function gc_date_n!
    set -gx GIT_COMMITTER_DATE "$argv[1]"
    git commit --date "$argv[1]" --no-edit --amend
    set -e GIT_COMMITTER_DATE
end
