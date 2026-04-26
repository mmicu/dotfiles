#!/bin/bash

set -e

SCRIPT_DIR="$(cd "$( dirname "$BASH_SOURCE[0]" )" && pwd)"

log() {
  local level="$1"
  local message="$2"

  echo "[$level] [$(date +'%Y-%m-%d %H:%M:%S')] $message"
}

log_info() {
  log "INFO" "$1"
}

log_error() {
  log "ERROR" "$1"
}

log_warning() {
  log "WARNING" "$1"
}

create_links() {
  create_link() {
    local src="$1"
    local dst="$2"

    mkdir -p $(dirname "$dst")

    if [[ -L "$dst" ]]; then
        echo "[WARNING] $src already symlinked"
        return
    fi

    if [[ -e "$dst" ]]; then
        echo "[ERROR] $dst exists but it's not a symlink. Please fix that manually"
        exit 1
    fi

    ln -s "$src" "$dst"
    echo "[OK] $src -> $dst"
  }

  # Link directories.
  create_link "$SCRIPT_DIR/.config/shell" "$HOME/.config/shell"
  create_link "$SCRIPT_DIR/.config/zsh"   "$HOME/.config/zsh"
  create_link "$SCRIPT_DIR/.local"        "$HOME/.local"

  # Link files
  # create_link "$SCRIPT_DIR/.config/vim/.vimrc" "$HOME/.vimrc"
  create_link "$SCRIPT_DIR/.zshenv" "$HOME/.zshenv"

  # Change permissions to scripts store in `.local`
  chmod -R +x "$HOME/.local/bin"
}

create_dirs() {
  # Check `HISTFILE` in `.zshrc`
  mkdir -p "$HOME/.cache/zsh"
}

main() {
  log_info "Installing..."

  create_dirs
  create_links
}

main "$@"
