# Shell setup (zsh)

Manual for `shell/zshrc` → `~/.zshrc`.

The shell is **zsh** with [Oh My Zsh](https://ohmyz.sh/) for plumbing,
[Starship](https://starship.rs/) for the prompt, and
[Zinit](https://github.com/zdharma-continuum/zinit) for fast plugin loading.
A set of modern Rust/Go CLI tools replace the classic coreutils via aliases.

## Install

> Order matters a little: install Homebrew first, then Oh My Zsh, then the rest.
> Zinit and its plugins install themselves on first shell launch — no manual step.

### 1. Homebrew (package manager)

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

### 2. Oh My Zsh

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyz/oh-my-zsh/master/tools/install.sh)" "" --unattended
```

### 3. Prompt + CLI tools

```bash
brew install \
  starship \      # prompt
  fastfetch \     # system info banner on shell start
  lsd \           # ls replacement (icons, tree)
  bat \           # cat replacement (syntax highlight)
  fd \            # find replacement
  ripgrep \       # grep replacement (rg)
  btop \          # top replacement
  duf \           # df replacement
  dust \          # du replacement
  neovim \        # vim/vi
  lazygit         # git TUI (lg)
```

### 4. A Nerd Font (icons for lsd / starship / fastfetch)

```bash
brew install --cask font-hack-nerd-font
```

### 5. Deploy

```bash
cd ~/workspace/config && ./install.sh
exec zsh   # reload; Zinit will bootstrap itself + plugins on first run
```

## What the config does

| Section | Purpose |
|---------|---------|
| Fastfetch | Shows a system banner on interactive shell start. |
| Oh My Zsh | Loads the `git` plugin; theme is empty because Starship owns the prompt. |
| Starship | Prompt rendering (`eval "$(starship init zsh)"`). |
| Zinit | Plugin manager; self-installs to `~/.local/share/zinit` if missing. |
| Zinit plugins | `fast-syntax-highlighting`, `zsh-autosuggestions`, `zsh-completions`. |
| Aliases | Map classic commands to modern tools (see below). |
| `add_to_path` | Helper to append dirs to `PATH` only if they exist and aren't already present. |
| `MY_PATHS` | Optional array of custom PATH entries (currently commented out). |

## Aliases

| Alias | Runs | | Alias | Runs |
|-------|------|-|-------|------|
| `ls`  | `lsd`        | | `du`  | `dust` |
| `ll`  | `lsd -la`    | | `vim` / `vi` | `nvim` |
| `lt`  | `lsd --tree` | | `lg`  | `lazygit` |
| `cat` | `bat`        | | `c`   | `clear` |
| `find`| `fd`         | | `..`  | `cd ..` |
| `grep`| `rg`         | | `...` | `cd ../..` |
| `top` | `btop`       | |       | |
| `df`  | `duf`        | |       | |

## Notes

- The dependencies above are **required** — without them the aliases point at
  missing binaries. Install them before (or right after) deploying.
- Starship's own config, if you add one, lives at `~/.config/starship.toml`.
  Consider adding it to this repo and to `install.sh` if you customize it.
