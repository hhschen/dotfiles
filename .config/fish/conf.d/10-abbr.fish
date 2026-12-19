# General abbr: Press Space or Enter to expand it into the full command;
# the command history records the command that was actually executed.

status is-interactive; or return

abbr -a :q 'exit'
abbr -a --position anywhere p0 '&> /dev/null'
abbr -a --position anywhere '!!' --function last_history_item

# Pipes
abbr -a --position anywhere L '| less'
abbr -a --position anywhere G '| '(command -q rg; and echo rg; or echo grep)

# Git
abbr -a --set-cursor gcm 'git commit -m "%"'
