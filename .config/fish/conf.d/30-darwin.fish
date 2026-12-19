# macOS only
test (uname) = Darwin; or return

# Homebrew
if test -x /opt/homebrew/bin/brew
    /opt/homebrew/bin/brew shellenv | source
else if test -x /usr/local/bin/brew
    /usr/local/bin/brew shellenv | source
end

status is-interactive; or return

set -gx HOMEBREW_NO_ANALYTICS 1
set -gx HOMEBREW_NO_ENV_HINTS 1

abbr -a o open
abbr -a --position anywhere C '| pbcopy'
abbr -a cc 'clang -Wall -Wextra -Wpedantic'

if type -q eza
    alias ls 'eza --icons=auto'
    alias ll 'eza --icons=auto -la --git --group-directories-first'
else
    alias ls 'ls -G'
    alias ll 'ls -lahG'
end
