# 03 — Buffers & Windows

## Vim refresher — windows and registers worth remembering

| Key | Action |
|-----|--------|
| `:e {file}` | Open a file into a buffer |
| `:bd` | Delete (close) the current buffer |
| `<C-w>=` | Equalise all window sizes |
| `<C-w>_` / `<C-w>\|` | Maximise height / width of current window |
| `<C-w>o` | Close all windows except the current one |
| `"ayiw` | Yank inner word into register `a` |
| `"ap` | Paste from register `a` |
| `:reg` | Show all register contents |
| `<C-r>a` | Paste from register `a` while in insert mode |
| `q{char}` | Record macro into register `{char}` |
| `@{char}` | Replay macro from register `{char}` |
| `@@` | Replay last macro |

---

## Buffers

Buffers are open files. You can have many open at once and switch between them.

| Key | Mnemonic | Action |
|-----|----------|--------|
| `<leader>bn` | **b**uffer **n**ext | Next buffer |
| `<leader>bp` | **b**uffer **p**rev | Prev buffer |
| `<leader>bd` | **b**uffer **d**elete | Close buffer without closing the window |
| `<leader>fb` | **f**ind **b**uffer | Fuzzy-pick from open buffers (fzf) |

**Try it:** open a few files with `<leader>ff`, then use `<leader>fb` to switch between them.
`<leader>fb` is usually faster than `<leader>bn`/`bp` once you have more than 3–4 buffers open.

---

## Splits

| Key | Action |
|-----|--------|
| `<C-w>v` | Split window vertically (standard Vim) |
| `<C-w>s` | Split window horizontally |
| `<C-h/j/k/l>` | Move between windows |

**Try it:** press `<C-w>v` to open a vertical split, then use `<C-h>` and `<C-l>` to move
between the two windows.

---

## Undotree — `<leader>uu`

Vim's undo is actually a **tree**, not a line. If you undo and then make a change, the old
future is still there — you just can't reach it with `u`/`<C-r>` alone. Undotree exposes the
full tree so you can travel to any past state.

You also have persistent undo enabled (`undofile = true`), so the tree survives closing Neovim.

| Key | Action |
|-----|--------|
| `<leader>uu` | Toggle undotree panel |
| `j` / `k` | Navigate states in the panel |
| `<CR>` | Travel to that undo state |
| `p` | Preview the diff at that state |

**Try it:**
1. Open `scratch/scratch.lua`
2. Make a few edits and saves
3. Press `<leader>uu` to open undotree
4. Navigate with `j`/`k` and press `<CR>` to jump to different states

---

## Sessions (persistence.nvim)

Sessions save and restore your open buffers and window layout per working directory. Useful
when you come back to a project after closing Neovim.

| Key | Action |
|-----|--------|
| `<leader>qs` | Save session now |
| `<leader>ql` | Load last session for the current directory |
| `<leader>qS` | Pick from all saved sessions |
| `<leader>qd` | Don't save on exit (for this session) |

**Try it:** open a few files, then press `<leader>qs`. Quit Neovim, reopen it from the same
directory, and press `<leader>ql` — all your buffers come back.

---

**Next:** `04_fzf.md`
