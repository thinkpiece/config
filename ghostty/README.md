# Ghostty setup

Manual for `ghostty/config` → `~/.config/ghostty/config`.

[Ghostty](https://ghostty.org/) is the terminal emulator. This config is tuned
for running [cmux](https://github.com/) (its own vertical tab sidebar) with the
Catppuccin Mocha theme, frosted-glass transparency, and dimmed unfocused splits
so it's easy to see which agent/pane is active.

## Install

### 1. Ghostty

```bash
brew install --cask ghostty
```

### 2. Fonts

The config sets two font families (primary + CJK fallback):

```bash
brew install --cask font-hack-nerd-font   # "Hack Nerd Font Mono"
```

`Noto Sans CJK KR` is the Korean fallback. Install it if not already present:

```bash
brew install --cask font-noto-sans-cjk-kr   # or font-noto-sans-cjk
```

### 3. Deploy

```bash
cd ~/workspace/config && ./install.sh
```

Reload Ghostty config without restarting: `Cmd+Shift+,`.

## Highlights of this config

| Area | What it sets |
|------|--------------|
| Theme | `Catppuccin Mocha` (built into Ghostty) + explicit 16-color palette. |
| Fonts | `Hack Nerd Font Mono` 15pt, `Noto Sans CJK KR` fallback, +15% cell height. |
| Cursor | Solid non-blinking block, rosewater tint, 0.55 opacity. |
| Transparency | `background-opacity = 0.95`, `background-blur = macos-glass-regular`. |
| Window | Generous padding, transparent titlebar, **tab bar hidden** (cmux owns tabs). |
| Splits | Unfocused panes dimmed to 0.65; new splits inherit working directory. |
| Scrollback | 50,000 lines (verbose agent/tool output). |
| Clipboard | copy-on-select, paste protection, trailing-space trim. |
| Shell integration | `detect` mode; ssh-env / ssh-terminfo / sudo features on. |
| macOS | `option-as-alt` (needed for word-nav keybindings), non-native fullscreen. |

## Notes

- `window-show-tab-bar = never` is intentional — cmux provides its own vertical
  tabs. Remove it if you use Ghostty standalone.
- `macos-option-as-alt = true` can conflict with Option-key characters on some
  non-US keyboards (e.g. `@` on Turkish layouts). See Ghostty issue #1653.
- The full Catppuccin Mocha palette is pinned explicitly at the bottom of the
  file so colors stay identical across terminal apps.
