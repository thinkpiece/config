#!/usr/bin/env bash
# -------------------------------------------------------------------------
# install.sh — deploy config files by symlinking them into place
#
# Each managed file is symlinked from this repo into its real location.
# Because they are symlinks, editing the live file edits the repo copy,
# so `git commit` is your backup — there is no separate sync step.
#
# Any pre-existing *real* file is moved aside to <file>.bak.<timestamp>
# before the symlink is created, so nothing is destroyed.
#
# Usage:
#   ./install.sh           # link everything
#   ./install.sh --dry-run # show what would happen, change nothing
# -------------------------------------------------------------------------
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DRY_RUN=false
[[ "${1:-}" == "--dry-run" ]] && DRY_RUN=true

# Map of "source (in repo)  ->  destination (in home)".
# Add a line here when you start managing a new file.
LINKS=(
  "shell/zshrc:$HOME/.zshrc"
  "ghostty/config:$HOME/.config/ghostty/config"
)

ts="$(date +%Y%m%d-%H%M%S)"

log()  { printf '  %s\n' "$*"; }
run()  { if $DRY_RUN; then log "[dry-run] $*"; else eval "$*"; fi; }

echo "Deploying dotfiles from: $REPO_DIR"
$DRY_RUN && echo "(dry-run: no changes will be made)"

for entry in "${LINKS[@]}"; do
  src="$REPO_DIR/${entry%%:*}"
  dst="${entry##*:}"

  if [[ ! -e "$src" ]]; then
    log "SKIP  $dst  (missing in repo: $src)"
    continue
  fi

  # Already the correct symlink? Nothing to do.
  if [[ -L "$dst" && "$(readlink "$dst")" == "$src" ]]; then
    log "OK    $dst  (already linked)"
    continue
  fi

  run "mkdir -p \"$(dirname "$dst")\""

  # Back up a real file (or wrong symlink) before replacing it.
  if [[ -e "$dst" || -L "$dst" ]]; then
    run "mv \"$dst\" \"$dst.bak.$ts\""
    log "BACKUP $dst -> $dst.bak.$ts"
  fi

  run "ln -s \"$src\" \"$dst\""
  log "LINK  $dst -> $src"
done

echo "Done."
