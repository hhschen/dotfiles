# Useful tools: fzf, bat, zoxide
status is-interactive; or return

# BAT
if command -q bat
    set -gx BAT_THEME ansi
end

# FZF
if command -q fzf
    set -gx FZF_DEFAULT_OPTS \
        --height=40% --layout=reverse --border \
        --highlight-line --info=inline-right --ansi \
        --gutter="' '" \
        --color=16,fg:-1,bg:-1,fg+:14,bg+:0,gutter:-1 \
        --color=border:-1,scrollbar:-1,separator:0,preview-border:-1 \
        --color=hl:3,hl+:9,info:10,header:4 \
        --color=marker:13,pointer:6,prompt:4,spinner:6,query:-1:regular

    if command -q fd
        set -l fd_cmd 'fd --hidden --strip-cwd-prefix --exclude .git'
        set -gx FZF_DEFAULT_COMMAND $fd_cmd
        set -gx FZF_CTRL_T_COMMAND $fd_cmd
        set -gx FZF_ALT_C_COMMAND "$fd_cmd --type=d"
    end

    if command -q eza
        set -l tree 'eza --tree --icons=always --color=always {} | head -200'
        set -gx FZF_ALT_C_OPTS "--preview '$tree'"

        if command -q bat
            set -gx FZF_CTRL_T_OPTS "--preview '[ -d {} ] && $tree || bat -n --color=always --line-range :500 {}'"
        end
    end

    fzf --fish | source
end

# Zoxide
if command -q zoxide
    zoxide init fish | source
end
