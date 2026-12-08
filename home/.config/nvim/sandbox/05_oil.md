# 05 — Oil (File Explorer)

Oil is different from a traditional sidebar explorer. It shows a directory as a **plain text
buffer**. You edit filenames and structure the same way you edit code — then `:w` to apply.

Two ways to open the sidebar:
- `<leader>e` — opens rooted at the **current file's directory** (good for exploring nearby files)
- `<leader>E` — opens rooted at the **project root** (cwd)

Both toggle: pressing the key again closes the sidebar.
Press `-` to open oil in the current window, navigating up to the parent directory.

---

## Navigation

| Key | Action |
|-----|--------|
| `<CR>` | Open file or enter directory |
| `-` | Go to parent directory |
| `<C-p>` | Preview file under cursor without opening it |
| `<C-l>` | Refresh the listing |
| `g.` | Toggle hidden files (dotfiles) |
| `g?` | Show all keymaps |
| `<leader>e` | Close the sidebar (toggles) |

**Try it:** press `<leader>e` to open Oil on the sandbox directory. Navigate into `05_oil/demo/`
with `<CR>`. Press `g.` to show/hide the `.env` file. Press `-` to go back up.

---

## Rename

Just edit the filename text in the buffer, then `:w`.

**Try it:**
1. Open `05_oil/demo/` in Oil
2. Move your cursor to `notes.md` inside `docs/` — navigate in with `<CR>`
3. Change `notes` to `readme` in the buffer (use `ciw` or whatever you like)
4. `:w` — the file is renamed on disk

---

## Delete

Delete the line, then `:w`. Files are **permanently deleted** — there is no trash, so be careful.

**Try it:**
1. Open `05_oil/demo/src/` in Oil
2. `dd` the line for `utils.py`
3. `:w` — file is moved to trash

---

## Create

Type a new line with the filename, then `:w`. Add `/` at the end to create a directory.

**Try it:**
1. Open `05_oil/demo/` in Oil
2. Go to a blank line and type `config.toml`
3. `:w` — the file is created

For a directory: type `logs/` (with trailing slash) and `:w`.

---

## Move

`dd` the line in the source directory, navigate to the target directory, `p` to paste, then `:w`.

**Try it:**
1. Open `05_oil/demo/src/` in Oil
2. `dd` the `main.py` line
3. Navigate up with `-` to `demo/`, then into `tests/` with `<CR>`
4. `p` to paste the line
5. `:w` — file is moved

---

## Open in split

Instead of `<CR>` to open a file, use:

| Key | Action |
|-----|--------|
| `<C-s>` | Open in vertical split |
| `<C-h>` | Open in horizontal split |

---

**Next:** `06_lsp/README.md`
