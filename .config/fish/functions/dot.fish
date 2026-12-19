function dot --wraps git --description 'Manage dotfiles (bare repo)'
    git --git-dir=$HOME/.local/share/dotfiles --work-tree=$HOME $argv
end
