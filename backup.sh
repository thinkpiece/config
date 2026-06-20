#!/usr/bin/env bash
# -------------------------------------------------------------------------
# backup.sh — pull the current live config files into this repo
#
# With the symlink workflow (see install.sh) this is normally unnecessary:
# the live file *is* the repo file, so `git commit` already captures edits.
#
# Use this when a file is NOT yet a symlink — e.g. on a fresh machine that
# already has its own ~/.zshrc and you want to import it here before running
# install.sh. It copies live -> repo and reports any drift.
#
# Usage:
#   ./backup.sh            # copy live files into the repo
#   ./backup.sh --dry-run  # show diffs only, copy nothing
# -------------------------------------------------------------------------
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DRY_RUN=false
[[ "${1:-}" == "--dry-run" ]] && DRY_RUN=true

# Same mapping as install.sh: "destination-in-repo:source-in-home".
FILES=(
  "shell/zshrc:$HOME/.zshrc"
  "ghostty/config:$HOME/.config/ghostty/config"
)

echo "Backing up live config -> $REPO_DIR"
$DRY_RUN && echo "(dry-run: showing diffs only)"

for entry in "${FILES[@]}"; do
  repo="$REPO_DIR/${entry%%:*}"
  live="${entry##*:}"

  if [[ ! -e "$live" ]]; then
    printf '  SKIP  %s  (no live file)\n' "$live"
    continue
  fi

  # If live is a symlink back into the repo, it is already in sync.
  if [[ -L "$live" && "$(readlink "$live")" == "$repo" ]]; then
    printf '  OK    %s  (symlinked, already in sync)\n' "$live"
    continue
  fi

  if diff -q "$live" "$repo" >/dev/null 2>&1; then
    printf '  SAME  %s\n' "$live"
    continue
  fi

  printf '  DIFF  %s\n' "$live"
  if $DRY_RUN; then
    diff -u "$repo" "$live" 2>/dev/null | sed 's/^/        /' || true
  else
    mkdir -p "$(dirname "$repo")"
    cp "$live" "$repo"
    printf '        copied -> %s\n' "${entry%%:*}"
  fi
done

echo "Done. Review with: git diff"
