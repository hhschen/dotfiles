if status is-interactive
    set -g fish_transient_prompt 1
end

# local config
test -f ~/.config/fish/config-local.fish; and source ~/.config/fish/config-local.fish
