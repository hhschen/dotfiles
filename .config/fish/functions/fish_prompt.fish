function fish_prompt --description "Minimal one-line prompt"
    set -l last_status $status

    # $ for normal user, # for root; red if the last command failed
    set -l suffix (fish_is_root_user; and echo '#'; or echo '$')
    set -l suffix_color brgreen
    test $last_status -ne 0; and set suffix_color $fish_color_error

    # user@host only over SSH
    set -q SSH_TTY; and echo -n (prompt_login)(set_color normal)' '

    # (branch) or (branch*) when dirty — one git call
    set -l git (command git status --porcelain=v2 --branch --untracked-files=no --ignore-submodules=dirty 2>/dev/null)
    if set -q git[1]
        set -l branch (string replace -rf '^# branch.head ' '' $git)
        test "$branch" = '(detached)'; and set branch (string sub -l 7 (string replace -rf '^# branch.oid ' '' $git))
        string match -qv '#*' $git; and set branch "$branch*"
        echo -n (set_color brpurple)"($branch)"(set_color normal)' '
    end

    echo -n (set_color brblue)(prompt_pwd -d 1 -D 2) (set_color $suffix_color)$suffix(set_color normal)' '
end
