#!/bin/sh
# Dotfiles bootstrap: bare repo + pick which configs to check out.
# Usage: curl -fsSL https://raw.githubusercontent.com/hhschen/dotfiles/main/.github/bootstrap.sh | sh
#        or: sh bootstrap.sh     (first run: clone + choose + checkout)
#        sh bootstrap.sh          (later: re-choose; adds/removes on disk)
set -eu
cd "$HOME"
REPO="${DOTFILES_REPO:-git@github.com:hhschen/dotfiles.git}"
GIT_DIR="${DOTFILES_DIR:-$HOME/.local/share/dotfiles}"

dot() { git --git-dir="$GIT_DIR" --work-tree="$HOME" "$@"; }

# 1. Clone (first run only)
first=0
if [ ! -d "$GIT_DIR" ]; then
    git clone --bare "$REPO" "$GIT_DIR"
    dot config status.showUntrackedFiles no
    dot config remote.origin.fetch '+refs/heads/*:refs/remotes/origin/*'
    dot fetch -q origin
    dot branch -q --set-upstream-to=origin/main main
    first=1
fi

# 2. Candidates: every dir under .config/ and .local/
candidates=$( { dot ls-tree -d --name-only HEAD .config/; dot ls-tree -d --name-only HEAD .local/; } )

# 3. Menu (fzf if present, else numbered list)
if command -v fzf >/dev/null 2>&1; then
    picked=$(printf '%s\n' "$candidates" | fzf --multi --prompt='dotfiles> ' \
        --header='Tab: select  Enter: confirm') || exit 0
else
    printf '%s\n' "$candidates" | nl -w2 -s') '
    printf 'Numbers to install (e.g. 1 3 5): '
    read -r nums </dev/tty
    picked=$(for n in $nums; do printf '%s\n' "$candidates" | sed -n "${n}p"; done)
fi
[ -n "$picked" ] || { echo 'Nothing selected.'; exit 0; }

# 4. Back up files that would be overwritten (first run only)
if [ "$first" = 1 ]; then
    backup="$HOME/.cache/dotfiles-backup-$(date +%Y%m%d-%H%M%S)"
    # shellcheck disable=SC2086
    dot ls-tree -r --name-only HEAD -- $picked | while IFS= read -r f; do
        if [ -e "$HOME/$f" ] || [ -L "$HOME/$f" ]; then
            mkdir -p "$backup/$(dirname "$f")"
            mv "$HOME/$f" "$backup/$f"
            echo "backup: $f"
        fi
    done
fi

# 5. Apply selection (cone mode: root files + chosen dirs)
# shellcheck disable=SC2086
dot sparse-checkout set $picked
[ "$first" = 1 ] && dot checkout

echo 'Checked out:'
dot sparse-checkout list
