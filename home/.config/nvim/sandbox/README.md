# Sandbox

A hands-on guide to this Neovim config. Assumes you know Vim — no modes tutorial, no `:wq` explainer.
This is about what **this config** adds on top of vanilla Vim.

## How to use this

Work through the numbered files in order. Each one focuses on one area, explains what the config
adds, and tells you exactly what to press. Most have a paired scratch file to practice on.

**Start Neovim from this directory** so that fzf and grep work across the sandbox files:

```
cd ~/.config/nvim/sandbox
nvim README.md
```

Then use `<leader>ff` to jump between files, or `<leader>e` to browse in Oil.


---

## Chapters

| File | What you'll learn |
|------|-------------------|
| `01_movement.md` | Enhanced movement: centered scrolling, wrap-aware j/k, indent jumping, Flash |
| `02_editing.md` | Surround, text objects, commenting, moving lines, folding |
| `03_buffers_windows.md` | Buffer navigation, splits, sessions, undotree |
| `04_fzf.md` | Fuzzy finding files, grep, buffers, help, diagnostics |
| `05_oil.md` | File explorer: navigate, rename, move, delete, create |
| `06_lsp/` | LSP per language: hover, definition, diagnostics, format on save |
| `07_git.md` | Gitsigns, Neogit, Diffview: hunks, staging, blame, full git UI |
| `08_terminal.md` | Floating terminal |
| `keybinds.md` | Full reference — every keybind in one place |

---

## Scratch files

`scratch/` has a blank file for each language. Use them to practice freely without breaking the
annotated examples.

---

## Resetting

The LSP and Oil demo files are intentionally transient — saving a file triggers format-on-save
and Oil operations modify the demo directory. When you want a clean slate:

```
# in the floating terminal (<leader>t)
./reset.sh
```

This restores `06_lsp/` and `05_oil/demo/` from `.templates/`.

---

## Tips

- `mini.clue` shows a hint popup after pausing mid-sequence — press `<leader>` and wait 300ms
- `:Mason` opens the LSP/tool installer UI
- `:lua vim.pack.update()` updates all plugins
