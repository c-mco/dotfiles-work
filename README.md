# dotfiles-work

Zsh + Starship, Neovim, tmux, and Ghostty config for a macOS work machine.

## Install

Install [Homebrew](https://brew.sh), then:

```sh
git clone https://github.com/c-mco/dotfiles-work.git ~/dotfiles
~/dotfiles/install.sh
```

Existing files are backed up to `<name>.bak.<timestamp>`.

## This repo is public

- Work-specific settings, tokens and internal hostnames go in `~/.zshrc.local`, which is not tracked.
- The config files are symlinks into this repo, so tools that edit `~/.zshrc` edit the repo too. Check `git diff` before committing.
- Git name and email are not set here. Set them on the machine with `git config --global`.

## Neovim

Needs 0.12+. See `~/.config/nvim/QUICKSTART.md`. Java support needs a JDK, which `install.sh` does not install.
