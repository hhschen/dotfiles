### --- Performance & Core Settings ---
setopt PROMPT_SUBST
zmodload zsh/system 2>/dev/null

### --- Configuration ---
# Transient prompt
local TRANSIENT_PROMPT='%F{green}➜%f '

# High-performance Git detection
# Uses 'git rev-parse' to quickly check if we're in a repo
_fast_git_info() {
    local ref
    ref=$(git symbolic-ref --short HEAD 2>/dev/null) || return
    # Only echo if we found a branch
    echo " on %F{yellow}$ref%f"
}

# Use $'\n' to ensure a real newline is rendered
function set_prompt {
    # Line 1: Space (if any) + Host + Path + Git
    local line1='${_p_space}%m: %F{cyan}%3~%f$(_fast_git_info)'
    # Line 2: Green $
    local line2='%F{green}$%f '

    # Concatenate with a real newline character
    PROMPT="${line1}"$'\n'"${line2}"
}

### --- Core Spacing & Transient Logic ---
typeset -g _p_space=""
_p_fd=0

# Reset spacing on clear screen (Ctrl+L)
zle -N clear-screen _tp_clear
_tp_clear() { _p_space="" ; zle .clear-screen }

# Handle Enter key: Trigger transient effect
zle -N zle-line-finish _tp_finish
_tp_finish() {
    (( ! _p_fd )) && {
        sysopen -r -o cloexec -u _p_fd /dev/null
        zle -F $_p_fd _tp_restore
    }
    PROMPT=$TRANSIENT_PROMPT RPROMPT="" zle reset-prompt && zle -R
}

# Restore full prompt and set spacing
_tp_restore() {
    exec {1}>&-
    (( ${+1} )) && zle -F $1
    _p_fd=0
    _p_space=$'\n'
    set_prompt
    zle reset-prompt && zle -R
}

# Handle Ctrl+C
zle -N send-break _tp_break
_tp_break() {
    _tp_finish
    zle .send-break
}

### --- Hook ---
_tp_precmd() {
    TRAPINT() {
        return $(( 128 + $1 ))
    }
    set_prompt
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd _tp_precmd
