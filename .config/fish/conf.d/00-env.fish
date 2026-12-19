# General Environment

# Variables
set -gx EDITOR nvim
set -gx PAGER less
set -gx LESS -FRX

# Implement XDG Directory
set -gx XDG_CONFIG_HOME $HOME/.config
set -gx XDG_DATA_HOME $HOME/.local/share
set -gx XDG_CACHE_HOME $HOME/.cache
set -gx XDG_STATE_HOME $HOME/.local/state
set -gx PYTHON_HISTORY $XDG_STATE_HOME/python/history
set -gx CARGO_HOME $XDG_DATA_HOME/cargo
set -gx RUSTUP_HOME $XDG_DATA_HOME/rustup

# PATH (only existing dirs are added; recomputed each startup)
fish_add_path -g ~/.local/bin ~/bin $CARGO_HOME/bin ~/go/bin
