# Dotfiles

My personal configuration files.

## Contents

| Tool | Path | Description |
|------|------|-------------|
| **Neovim** | `nvim/` | AstroNvim-based config with custom plugins |
| **Zellij** | `zellij/` | Terminal multiplexer config |
| **Starship** | `starship/` | Shell prompt theme |
| **Zsh** | `zsh/` | Shell configuration (.zshrc) |
| **Zed** | `zed/` | Editor settings, keymaps and themes |
| **Kitty** | `kitty/` | Terminal config, palette, custom tabs and scrollback pager |
| **Ghostty** | `ghostty/` | Terminal config and GTK tab-bar stylesheet |
| **GNOME Terminal** | `gnome-terminal/` | Night Owl terminal color scheme |

## Updating the repo

Run `./update.sh` to copy the active Zed, Kitty, Starship, Ghostty, Neovim, Zsh and lsd configs into
this repo. You can also select configs by name, e.g. `./update.sh kitty starship`
or `./update.sh nvim zsh`. The script skips missing sources and files already
linked to the repo, and does not delete files from the repo. Review `git status`
and `git diff` before committing.

The current machine's Zsh configuration is saved as `zsh/.zshrc-aurean`;
the existing `zsh/.zshrc` is kept separately.

## Installation

Run these commands from the repo root. Back up any existing configs first.

### Neovim

```bash
ln -sf $(pwd)/nvim ~/.config/nvim
```

### Zellij

```bash
mkdir -p ~/.config/zellij
ln -sf $(pwd)/zellij/config.kdl ~/.config/zellij/config.kdl
```

### Starship

```bash
ln -sf $(pwd)/starship/starship.toml ~/.config/starship.toml
```

### Zsh

```bash
ln -sf $(pwd)/zsh/.zshrc ~/.zshrc
```

### Zed

```bash
mkdir -p ~/.config/zed/themes
ln -sf "$PWD/zed/settings.json" ~/.config/zed/settings.json
ln -sf "$PWD/zed/keymap.json" ~/.config/zed/keymap.json
for theme in "$PWD"/zed/themes/*.json; do ln -sf "$theme" ~/.config/zed/themes/; done
```

### Kitty

```bash
mkdir -p ~/.config/kitty/kitty-themes ~/.local/bin
cp kitty/kitty.conf kitty/tab_bar.py ~/.config/kitty/
cp kitty/kitty-themes/01-Wallust.conf ~/.config/kitty/kitty-themes/
install -m 755 kitty/bin/kitty-scrollback-nvim ~/.local/bin/
```

The scrollback pager uses Perl and Neovim. If you install on another machine,
adjust the `scrollback_pager` path in `kitty.conf` and the Neovim path in the
helper if needed.

### Ghostty

```bash
mkdir -p ~/.config/ghostty
cp ghostty/config ghostty/tab-bar.css ~/.config/ghostty/
```

On another machine, adjust `gtk-custom-css` in `config` to point to your copy of
`tab-bar.css`.

### GNOME Terminal

```bash
# Import the terminal profile
dconf load /org/gnome/terminal/legacy/profiles:/ < gnome-terminal/night-owl-term.dconf
```
