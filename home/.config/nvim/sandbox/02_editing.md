# 02 — Editing

## Vim refresher — editing worth remembering

| Key | Action |
|-----|--------|
| `ciw` / `diw` / `yiw` | Change / delete / yank inner word |
| `ci"` / `di"` | Change / delete inside quotes |
| `C` | Change to end of line (like `c$`) |
| `D` | Delete to end of line (like `d$`) |
| `xp` | Swap current character with next |
| `~` | Toggle case of character under cursor |
| `gU{motion}` / `gu{motion}` | Uppercase / lowercase a motion (`gUiw` = uppercase word) |
| `>>`  / `<<` | Indent / dedent current line |
| `.` | Repeat last change — use this constantly |
| `<C-a>` / `<C-x>` | Increment / decrement number under cursor |
| `r{char}` | Replace single character without entering insert mode |
| `R` | Enter replace mode (overtype) |
| `o` / `O` | Open new line below / above and enter insert mode |

---

Open `scratch/scratch.lua` alongside this file to practice — `<C-w>v` to split vertically, then `<leader>ff` and type `scratch.lua`.

---

## Commenting — `gc` (mini.comment)

`gc` = **g**o **c**omment. Works as an operator, so it takes a motion.

| Key | Action |
|-----|--------|
| `gcc` | Toggle comment on current line |
| `gc` + motion | Comment a motion — `gcip` comments the paragraph, `gc3j` comments 3 lines down |
| `gc` (visual) | Comment the selection |

**Try it:** put your cursor on a line in the scratch file and press `gcc`. Press it again to uncomment.
Try `gcip` to comment a whole paragraph at once.

---

## Surround — `sa/sd/sr` (mini.surround)

`s` = **s**urround, second letter is the action: **a**dd, **d**elete, **r**eplace.

### Adding (`sa` + motion + char)

| What you press | Result |
|----------------|--------|
| `saiwb` | `hello` → `(hello)` — **a**round **i**nner **w**ord with **b**rackets |
| `saiwB` | `hello` → `{hello}` — **B**races |
| `saiw"` | `hello` → `"hello"` |
| `saiw'` | `hello` → `'hello'` |
| Visual then `sa"` | wraps the selection in `"..."` |

### Deleting (`sd` + char)

| What you press | Result |
|----------------|--------|
| `sd"` | `"hello"` → `hello` |
| `sdb` | `(hello)` → `hello` |
| `sdt` | `<b>hello</b>` → `hello` — **t**ag |

### Replacing (`sr` + old + new)

| What you press | Result |
|----------------|--------|
| `sr"'` | `"hello"` → `'hello'` |
| `srb"` | `(hello)` → `"hello"` |
| `sr'B` | `'hello'` → `{hello}` |

**Chars:** `b`/`(` = `()`, `B`/`{` = `{}`, `[` = `[]`, `"` `'` `` ` `` = quotes, `t` = HTML tag.

**Try it:** in the scratch file, put your cursor on the word `greet` and try:
- `saiwb` → `(greet)`
- then `sd(` → `greet` again
- then `saiw"` → `"greet"`
- then `sr"'` → `'greet'`

---

## Text Objects — `a`/`i` (mini.ai)

These extend the built-in `a` (**a**round) and `i` (**i**nside) with treesitter-aware objects.

| Object | Keys | Selects |
|--------|------|---------|
| **f**unction | `if` / `af` | inside / around function body |
| **c**lass | `ic` / `ac` | inside / around class |
| **a**rgument | `ia` / `aa` | inside / around a function argument |
| **b**rackets | `ib` / `ab` | inside / around `()` |
| **B**races | `iB` / `aB` | inside / around `{}` |
| **t**ag | `it` / `at` | inside / around HTML tag |
| quotes | `i"` / `a"` | inside / around `"..."` |

**Examples:**
- `vif` — visually select inside a function
- `daa` — delete an argument (including the comma)
- `cib` — change everything inside `(...)`
- `yat` — yank around an HTML tag

**Next/last:** `an"` = next string, `al"` = previous string. Useful when there are multiple on one line.

**Jump to edge:** `g[` / `g]` move the cursor to the start/end of the text object.

---

## Moving Lines — `<M-j/k/h/l>` (mini.move)

Alt+j/k/h/l moves the current line or visual selection. On macOS these may show as `∆`/`˚` in some terminals.

| Key | Mode | Action |
|-----|------|--------|
| `<M-j>` / `∆` | Normal / Visual | Move line or selection down |
| `<M-k>` / `˚` | Normal / Visual | Move line or selection up |
| `<M-h>` / `<M-l>` | Normal / Visual | Dedent / indent line or selection |

Consecutive moves are all undone by a single `u`.

---

## Black Hole Delete & Paste

Normally deleting overwrites your yank register. These bindings avoid that.

| Key | Mode | Action |
|-----|------|--------|
| `<leader>X` | Normal / Visual | Delete without yanking (**e**xcise) |
| `<leader>p` | Visual | Paste without overwriting the register |

**Try it:** yank a word with `yiw`, then use `<leader>X` to delete something else, then paste with `p` —
the original yank is still there.

---

## Folding

Folds follow treesitter structure — function bodies, if blocks, classes.

| Key | Action |
|-----|--------|
| `za` | Toggle fold under cursor |
| `zc` / `zo` | Close / open fold |
| `zM` | Close all folds in file |
| `zR` | Open all folds in file |
| `zj` / `zk` | Jump to next / prev fold |

`foldlevel` starts at 99 so all folds are open when you load a file.

**Try it:** in `scratch/scratch.lua`, press `zM` to close all folds — every function collapses.
Then move to a fold with `zj` and press `zo` to open just that one. `zR` opens everything again.

---

**Next:** `03_buffers_windows.md`
