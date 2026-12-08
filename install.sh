#!/usr/bin/env bash
# macOS setup: installs tools, then symlinks files under home/ into $HOME.
# Existing files are renamed to <name>.bak.<timestamp>. Safe to re-run.
#   ./install.sh          install tools and link
#   ./install.sh --link   link only
set -euo pipefail

REPO="$(cd "$(dirname "$0")" && pwd)"
STAMP="$(date +%Y%m%d%H%M%S)"

LINKS=(
  .zshrc
  .zprofile
  .zsh_plugins.txt
  .tmux.conf
  .hushlogin
  .config/starship.toml
  .config/tmux/disk_bar.sh
  .config/ghostty/config
  .config/gh/config.yml
  .config/nvim
)

install_tools() {
  if ! command -v brew >/dev/null; then
    [[ -x /opt/homebrew/bin/brew ]] || { echo "Install Homebrew first: https://brew.sh" >&2; exit 1; }
    eval "$(/opt/homebrew/bin/brew shellenv)"
  fi

  brew install git tmux neovim fzf zoxide starship eza bat ripgrep fd gh antidote openjdk@21
  brew install --cask ghostty font-jetbrains-mono-nerd-font ||
    echo "!! Ghostty or the font did not install; add them by hand if you need them."

  export NVM_DIR="$HOME/.nvm"
  if [[ ! -d "$NVM_DIR" ]]; then
    git clone https://github.com/nvm-sh/nvm.git "$NVM_DIR"
    git -C "$NVM_DIR" checkout -q "$(git -C "$NVM_DIR" describe --abbrev=0 --tags)"
  fi
  # Neovim's language servers need Node
  set +eu
  . "$NVM_DIR/nvm.sh"
  nvm install --lts || echo "!! Node install failed; run: nvm install --lts"
  set -eu
}

link_files() {
  local rel src dst
  for rel in "${LINKS[@]}"; do
    src="$REPO/home/$rel"
    dst="$HOME/$rel"
    [[ -L "$dst" && "$(readlink "$dst")" == "$src" ]] && continue
    mkdir -p "$(dirname "$dst")"
    if [[ -e "$dst" || -L "$dst" ]]; then
      mv "$dst" "$dst.bak.$STAMP"
      echo "backed up $dst"
    fi
    ln -s "$src" "$dst"
    echo "linked    $dst"
  done
}

[[ "${1:-}" == "--link" ]] || install_tools
link_files
echo "Done. Open a new terminal, then run nvim and let plugins and tools install."
