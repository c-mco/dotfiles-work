# Neovim Setup — Complete Reference

---

## LSP

`K` is Vim's traditional "keyword lookup" key, repurposed by LSP for hover docs.
Navigation lives under `<leader>g` (**g**o).

| Key | Mnemonic | Action |
|-----|----------|--------|
| `K` | Keyword | Hover docs — press `K` again to jump into the float |
| `<leader>gd` | **g**o **d**efinition | Jump to definition (fzf picker) |
| `<leader>gr` | **g**o **r**eferences | All usages (fzf) |
| `<leader>ca` | **c**ode **a**ction | Fix, refactor, auto-import (normal or visual mode) |
| `<leader>rn` | **r**e**n**ame | Rename symbol across all files |

---

## Diagnostics

Errors show as virtual lines beneath the current line (not inline prefix text).

| Key | Action |
|-----|--------|
| `[d` | Jump to prev diagnostic |
| `]d` | Jump to next diagnostic |
| `<leader>de` | Show diagnostic float under cursor |

---

## Trouble

`<leader>x` = e**x**pand / problem list. Opens a panel with rich diagnostic browsing.

| Key | Action |
|-----|--------|
| `<leader>xx` | Workspace diagnostics |
| `<leader>xb` | Buffer diagnostics |
| `<leader>xs` | Document symbols |
| `<leader>xl` | LSP definitions & references |
| `<leader>xq` | Quickfix list |

---

## FZF

All find commands live under `<leader>f` (**f**ind).

| Key | Mnemonic | Action |
|-----|----------|--------|
| `<leader>ff` | **f**ind **f**iles | Find files |
| `<leader>fg` | **f**ind **g**rep | Live grep across project |
| `<leader>fb` | **f**ind **b**uffer | Switch buffers |
| `<leader>fh` | **f**ind **h**elp | Search help tags |
| `<leader>fd` | **f**ind **d**iagnostics | Diagnostics in current file |

Inside any fzf picker: `<C-q>` sends all results to the quickfix list.

---

## Flash

Flash replaces hop/leap for fast cursor placement. Type a pattern, press the label shown.

**Note:** `s` and `S` override native substitute. Use `cl` (change char) or `cc` (change line) instead.

| Key | Mode | Action |
|-----|------|--------|
| `s` | n/x/o | Jump to any location — type pattern, pick label |
| `S` | n/x/o | Select a treesitter node visually |
| `r` | operator-pending | Remote flash — operator applies at a distant location |
| `R` | operator-pending/visual | Treesitter search across file |
| `<C-s>` | command-line | Toggle flash highlighting during `/` search |

---

## Treesitter Context

| Key | Action |
|-----|--------|
| `[c` | Jump up to the enclosing function/class shown in the context bar |

---

## Git Hunks

A "hunk" is a contiguous block of changes. All bindings use `h` (**h**unk) as the second key.

| Key | Mnemonic | Action |
|-----|----------|--------|
| `]h` | next **h**unk | Jump to next hunk |
| `[h` | prev **h**unk | Jump to prev hunk |
| `<leader>hp` | **h**unk **p**review | Preview hunk in float |
| `<leader>hs` | **h**unk **s**tage | Stage hunk under cursor (normal or visual) |
| `<leader>hr` | **h**unk **r**eset | Reset hunk to HEAD (normal or visual) |
| `<leader>hb` | **h**unk **b**lame | Blame current line (full commit info) |

---

## Neogit & Diffview

Neogit is a Magit-style git UI. Diffview gives a side-by-side diff and file history viewer.

| Key | Mnemonic | Action |
|-----|----------|--------|
| `<leader>gg` | **g**it **g**ui | Open Neogit |
| `<leader>gv` | **g**it **v**iew diff | Open Diffview (staged + unstaged) |
| `<leader>gf` | **g**it **f**ile history | History for current file |
| `<leader>gF` | **g**it **F**ull history | History for entire repo |

---

## File Explorer (Oil)

`<leader>e` opens a 35-column sidebar rooted at the **current file's directory**.
`<leader>E` opens the same sidebar rooted at the **project root** (cwd).
`-` opens oil in the current window navigating up to the parent directory.
Oil shows directories as a plain text buffer — edit filenames like text, then `:w` to apply.

| Key | Mnemonic | Action |
|-----|----------|--------|
| `<leader>e` | **e**xplorer (here) | Toggle sidebar at current file's directory |
| `<leader>E` | **E**xplorer (root) | Toggle sidebar at project root |
| `<CR>` | — | Open file (in nearest non-oil window) or enter directory |
| `-` | parent | Go to parent directory |
| `<C-p>` | **p**review | Preview file without opening |
| `<C-s>` | **s**plit vertical | Open in vertical split |
| `<C-h>` | **h**orizontal | Open in horizontal split |
| `<C-l>` | re**l**oad | Refresh directory listing |
| `g.` | `.` = dotfiles | Toggle hidden files |
| `gs` | **g**o **s**ort | Change sort order |
| `gx` | **g**o e**x**ternal | Open with system app |
| `g?` | help | Show all keymaps |

**Rename:** edit the filename text, then `:w`.
**Delete:** `dd` the line, then `:w`. Goes to trash (not permanently deleted).
**Move:** `dd` the line, navigate to the target dir, `p`, then `:w`.
**Create:** type a new line with the filename (add `/` at end for directory), then `:w`.

---

## Completion

Triggers automatically. While the menu is open:

| Key | Action |
|-----|--------|
| `<C-Space>` | Show / hide menu |
| `<C-n>` | Next item |
| `<C-p>` | Prev item |
| `<CR>` | Accept |

---

## Commenting (mini.comment)

| Key | Action | Demo |
|-----|--------|------|
| `gcc` | Toggle comment on current line | `local x = 1` → `-- local x = 1` |
| `gc` + motion | Comment a motion | `gcip` comments the paragraph |
| `gc` (visual) | Comment selection | select 3 lines, `gc` |

---

## Surround (mini.surround)

All surround ops start with `s` (**s**urround). Second letter is the action.

| Key | Mnemonic | Action | Demo |
|-----|----------|--------|------|
| `sa` | **s**urround **a**dd | Add surround | `saiwb` on `hello` → `(hello)` |
| `sd` | **s**urround **d**elete | Delete surround | `sd"` on `"hello"` → `hello` |
| `sr` | **s**urround **r**eplace | Replace surround | `sr"'` on `"hello"` → `'hello'` |
| `sf` | **s**urround **f**ind | Find next surrounding | `sf"` jumps to next `"..."` |
| `sF` | **s**urround **F**ind left | Find prev surrounding | `sF"` jumps left |
| `sh` | **s**urround **h**ighlight | Flash the surrounding | `sh"` flashes `"..."` |

**Surround characters:**
`b` or `(` = `()`, `B` or `{` = `{}`, `[` = `[]`, `'` `"` `` ` `` = quotes, `t` = HTML tag.

---

## Text Objects (mini.ai)

`a` = **a**round (includes delimiters), `i` = **i**nside (excludes delimiters).

| Object | Example | What it selects |
|--------|---------|----------------|
| `f` | `vif` / `vaf` | Inside / around **f**unction |
| `c` | `vic` / `vac` | Inside / around **c**lass |
| `a` | `via` / `vaa` | Inside / around **a**rgument |
| `b` | `vib` / `vab` | Inside / around `()` **b**rackets |
| `B` | `viB` / `vaB` | Inside / around `{}` **B**races |
| `"` `'` `` ` `` | `vi"` | Inside quotes |
| `t` | `vit` / `vat` | Inside / around HTML **t**ag |

**Next/last variants:** `an"` = **a**round **n**ext `"..."`, `al"` = **a**round **l**ast `"..."`.
**Jump to edge:** `g[` / `g]` move cursor to start/end of the text object.

---

## Indent Scope (mini.indentscope)

| Key | Action |
|-----|--------|
| `[i` | Jump to top of current indent scope |
| `]i` | Jump to bottom of current indent scope |
| `ii` | Select inside indent scope (text object) |
| `ai` | Select scope including border lines |

---

## Moving Lines (mini.move)

| Key | Mode | Action |
|-----|------|--------|
| `<M-j>` | Normal / Visual | Move line or selection down |
| `<M-k>` | Normal / Visual | Move line or selection up |
| `<M-h>` / `<M-l>` | Normal / Visual | Dedent / indent line or selection |

`<M-*>` = Option on Mac. Consecutive moves undo with a single `u`.

---

## Folding

| Key | Action |
|-----|--------|
| `zc` / `zo` | Close / open fold under cursor |
| `za` | Toggle fold |
| `zM` | Close all folds in file |
| `zR` | Open all folds in file |
| `zj` / `zk` | Jump to next / prev fold |

---

## Undotree

| Key | Action |
|-----|--------|
| `<leader>uu` | Toggle undotree panel |
| `j` / `k` | Navigate undo states (in the panel) |
| `<CR>` | Travel to that undo state |
| `p` | Preview diff of that state |

---

## Buffers & Windows

| Key | Mnemonic | Action |
|-----|----------|--------|
| `<leader>bn` | **b**uffer **n**ext | Next buffer |
| `<leader>bp` | **b**uffer **p**rev | Prev buffer |
| `<leader>bd` | **b**uffer **d**elete | Close buffer without closing window |
| `<C-h/j/k/l>` | — | Move between windows |

---

## Session (persistence.nvim)

Sessions save and restore your open buffers and layout per working directory.

| Key | Action |
|-----|--------|
| `<leader>qs` | Save session |
| `<leader>ql` | Load last session for current directory |
| `<leader>qS` | Pick from saved sessions |
| `<leader>qd` | Don't save session on exit |

---

## Editor

| Key | Action |
|-----|--------|
| `<leader>t` | Toggle floating terminal |
| `<Esc>` (terminal insert) | Exit terminal insert mode (terminal stays open) |
| `<leader>e` | Toggle Oil sidebar (current file's dir) |
| `<leader>E` | Toggle Oil sidebar (project root) |
| `-` | Open parent dir in Oil (current window) |
| `<leader>uu` | Toggle undotree |
| `<leader>/` | Clear search highlights |
| `<leader>p` (visual) | Paste without overwriting yank register |
| `<leader>X` | Delete to black hole (nothing yanked) |
| `<` / `>` (visual) | Indent left/right and keep selection |
| `J` | Join lines, cursor stays in place |
| `n` / `N` | Next/prev search result, always centered |
| `<C-d>` / `<C-u>` | Half-page scroll, always centered |

---

## UI Toggles

| Key | Action |
|-----|--------|
| `<leader>ui` | Toggle inlay hints (parameter names, inferred types) |
| `<leader>us` | Toggle spell check |

---

## Notifications

| Key | Action |
|-----|--------|
| `<leader>nh` | Show notification history |

---

## Auto Pairs (mini.pairs)

Brackets, quotes, and backticks are automatically closed as you type.

| You type | You get | Cursor |
|----------|---------|--------|
| `(` | `()` | inside |
| `{` | `{}` | inside |
| `[` | `[]` | inside |
| `"` | `""` | inside |
| `'` | `''` | inside |
| `` ` `` | ` `` ` | inside |

`<BS>` inside an empty pair deletes both characters.

---

## Cursor Word (mini.cursorword)

The word under your cursor is automatically underlined everywhere it appears in the visible buffer.
No keypress needed — just move your cursor onto a word.

---

## Plugin Management

| Command | Action |
|---------|--------|
| `:lua vim.pack.update()` | Update all plugins |
| `:Mason` | Open Mason UI — install/update LSP servers |

In Mason: `i` install, `X` uninstall, `u` update, `g?` help.

---

## Key Hints

`mini.clue` shows a cheat-sheet popup after `300ms` when you pause mid-sequence.
Try pressing `<leader>` and waiting — it lists everything available from that prefix.
