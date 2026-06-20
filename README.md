# config

Junyoung Park's terminal configuration files, deployment scripts, and setup manuals.

Config files live in this repo and are **symlinked** into place by `install.sh`.
Because they're symlinks, editing a live file (e.g. `~/.zshrc`) edits the repo copy —
so committing to git *is* your backup. There is no separate sync step to remember.

## Layout

```
config/
├── install.sh          # deploy: symlink repo files into the system
├── backup.sh           # import live files into the repo (for fresh machines / drift)
├── shell/
│   ├── zshrc           # → ~/.zshrc
│   └── README.md       # zsh / shell setup manual
├── ghostty/
│   ├── config          # → ~/.config/ghostty/config
│   └── README.md       # Ghostty terminal setup manual
└── docs/
    └── openvpn.md      # OpenVPN (Synology) manual
```

## Quick start on a new machine

```bash
git clone https://github.com/thinkpiece/config.git ~/workspace/config
cd ~/workspace/config

# 1. Install the tools each config needs (see the per-folder READMEs)
#    shell/README.md  and  ghostty/README.md

# 2. (Optional) preview what will be linked
./install.sh --dry-run

# 3. Deploy — symlinks everything, backing up any existing real files
./install.sh
```

Any file already present is moved to `<file>.bak.<timestamp>` before linking, so
nothing is overwritten destructively.

## Daily use

- **Edit** configs anywhere — the live file and the repo file are the same thing.
- **Save** changes: `git add -A && git commit -m "..." && git push`
- **Add a new file to manage**: drop it under a folder, then add one line to the
  `LINKS=()` array in `install.sh` (and `FILES=()` in `backup.sh`).

## Importing an existing machine's config

If a machine already has its own `~/.zshrc` etc. that you want to keep:

```bash
./backup.sh --dry-run   # see what differs
./backup.sh             # copy live files into the repo
git diff                # review, then commit
./install.sh            # now symlink them back
```

## Manuals

| Topic | File |
|-------|------|
| Shell / zsh setup | [shell/README.md](shell/README.md) |
| Ghostty terminal  | [ghostty/README.md](ghostty/README.md) |
| OpenVPN (Synology)| [docs/openvpn.md](docs/openvpn.md) |
