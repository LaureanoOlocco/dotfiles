#!/usr/bin/env bash

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"

copy_file() {
  local src="$1" dest="$DOTFILES_DIR/$2"
  if [[ ! -f "$src" ]]; then
    printf '  [skip] No existe: %s\n' "$src"
  elif [[ "$src" -ef "$dest" ]]; then
    printf '  [skip] Ya está en el repo: %s\n' "$src"
  else
    mkdir -p "$(dirname "$dest")"
    cp -- "$src" "$dest"
    printf '  [ok] %s -> %s\n' "$src" "$dest"
  fi
}

copy_tree() {
  local src="$CONFIG_DIR/$1" dest="$DOTFILES_DIR/$1"
  if [[ ! -d "$src" ]]; then
    printf '  [skip] No existe: %s\n' "$src"
  elif [[ "$src" -ef "$dest" ]]; then
    printf '  [skip] Ya está en el repo: %s\n' "$src"
  else
    mkdir -p "$dest"
    rsync -a --exclude='.git' --exclude='backups/' --exclude='__pycache__/' \
      --exclude='*.bak*' --exclude='.luarc.json' "$src/" "$dest/"
    printf '  [ok] %s -> %s\n' "$src" "$dest"
  fi
}

if [[ $# -eq 0 ]]; then
  set -- zed kitty starship ghostty nvim zsh lsd
fi

for tool in "$@"; do
  case "$tool" in
    zed|kitty|starship|ghostty|nvim|zsh|lsd|zellij|alacritty) ;;
    *) printf 'Config desconocida: %s\n' "$tool" >&2; exit 1 ;;
  esac
done

echo "==> Actualizando dotfiles..."
for tool in "$@"; do
  case "$tool" in
    zed)
      copy_file "$CONFIG_DIR/zed/settings.json" zed/settings.json
      copy_file "$CONFIG_DIR/zed/keymap.json" zed/keymap.json
      for theme in "$CONFIG_DIR"/zed/themes/*.json; do
        [[ -f "$theme" ]] || continue
        copy_file "$theme" "zed/themes/${theme##*/}"
      done
      ;;
    kitty)
      copy_file "$CONFIG_DIR/kitty/kitty.conf" kitty/kitty.conf
      copy_file "$CONFIG_DIR/kitty/tab_bar.py" kitty/tab_bar.py
      copy_file "$CONFIG_DIR/kitty/kitty-themes/01-Wallust.conf" kitty/kitty-themes/01-Wallust.conf
      copy_file "$HOME/.local/bin/kitty-scrollback-nvim" kitty/bin/kitty-scrollback-nvim
      ;;
    starship) copy_file "$CONFIG_DIR/starship.toml" starship/starship.toml ;;
    ghostty)
      copy_file "$CONFIG_DIR/ghostty/config" ghostty/config
      copy_file "$CONFIG_DIR/ghostty/tab-bar.css" ghostty/tab-bar.css
      ;;
    zsh)
      copy_file "$HOME/.zshrc" zsh/.zshrc-aurean
      copy_file "$HOME/.zsh_aliases" zsh/.zsh_aliases
      ;;
    lsd)
      copy_file "$CONFIG_DIR/lsd/colors.yaml" lsd/colors.yaml
      copy_file "$CONFIG_DIR/lsd/ll.yaml" lsd/ll.yaml
      ;;
    nvim|zellij|alacritty) copy_tree "$tool" ;;
  esac
done

echo ""
printf '==> Listo. Revisá los cambios con: git -C %q status\n' "$DOTFILES_DIR"
