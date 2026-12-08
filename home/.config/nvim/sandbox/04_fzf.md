# 04 — FZF

All fuzzy-find commands live under `<leader>f` (**f**ind). fzf-lua powers all of them with a
consistent picker UI. Inside any picker: type to filter, `<CR>` to open, `<Esc>` to cancel,
`<C-j>`/`<C-k>` to move up/down, `<C-q>` to send all results to the quickfix list.

---

## Files — `<leader>ff`

Finds files in the current working directory recursively. Respects `.gitignore`.

**Try it:** press `<leader>ff` and type `scratch` — the scratch files appear instantly.

---

## Live Grep — `<leader>fg`

Searches file **contents** across the whole project as you type. This is ripgrep under the hood.

**Try it:** press `<leader>fg` and type `greet` — every file in the sandbox that mentions `greet`
appears with the matching line shown.

---

## Buffers — `<leader>fb`

Picks from currently open buffers. Faster than cycling with `<leader>bn`/`bp` when you have
several files open.

---

## Help — `<leader>fh`

Fuzzy-searches all of Neovim's `:help` tags. Much faster than `:help <tab>`.

**Try it:** press `<leader>fh` and type `oil` or `gitsigns` to find plugin docs.

---

## Diagnostics — `<leader>fd`

| Key | Mnemonic | Action |
|-----|----------|--------|
| `<leader>fd` | **f**ind **d**iagnostics | Diagnostics in current file |

**Try it:** open `06_lsp/lua/test.lua` — LSP will flag `unused_var`. Then press `<leader>fd`
to see all diagnostics in a picker.

For a richer diagnostic panel across the workspace, use Trouble: `<leader>xx`.

---

**Next:** `05_oil.md`
