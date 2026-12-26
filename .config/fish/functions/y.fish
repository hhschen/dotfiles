command -q pd; or return

function y --description "Browser directory, cd on quit"
    set -l dest (pd $argv); and cd -- $dest
end
