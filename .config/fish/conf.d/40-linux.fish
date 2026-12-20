# Linux only
test (uname) = Linux; or return

status is-interactive; or return

if test "$TERM" = linux
    set -gx LANG C.UTF-8
end

abbr -a --position anywhere C '| wl-copy'
abbr -a errlog 'journalctl -p 3 -xb'
abbr -a open xdg-open
abbr -a cc 'gcc -Wall -Wextra -Wpedantic'

if type -q eza
    alias ls 'eza --icons=auto'
    alias ll 'eza --icons=auto -la --git --group-directories-first'
else
    alias ls 'ls --color=auto'
    alias ll 'ls -lah --color=auto'
end
