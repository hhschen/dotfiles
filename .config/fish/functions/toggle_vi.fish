# functions/toggle_vi_mode.fish
function toggle_vi --description 'Toggle vi mode'
    if test "$fish_key_bindings" = fish_vi_key_bindings
        set -g fish_key_bindings fish_default_key_bindings
    else
        set -g fish_key_bindings fish_vi_key_bindings
    end
    commandline -f repaint
end
