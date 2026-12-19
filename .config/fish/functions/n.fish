function n --wraps nnn --description 'Move directory with nnn'
    set -q NNNLVL; and test $NNNLVL -ge 1; and echo "nnn is already running"; and return
    set -x NNN_TMPFILE (mktemp -t "nnn-cwd.XXXXXX")
    command nnn $argv
    if test -s "$NNN_TMPFILE"
        source "$NNN_TMPFILE"
    end
    command rm -f -- "$NNN_TMPFILE"
end
