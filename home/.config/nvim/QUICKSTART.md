# ⚡ Neovim Quickstart & Field Guide

Welcome back! If it's been months since you last coded, don't worry. This guide gives you the mental model and cheatsheet for this configuration.

> **💡 The #1 Rule if you forget anything:**
> **Press `<Space>` and wait 300ms.**
> `mini.clue` will pop up with a labeled menu of every command and prefix group.
> The same works for `g`, `[`, `]`, `<C-w>`, and `z`.

---

## 🧭 The 30-Second Survival Kit

The handful of commands you use 90% of the time:

| Need | Keys | What it does |
|:---|:---|:---|
| **Find any file** | `<leader>ff` | Fuzzy find by filename (`fzf-lua`) |
| **Search text** | `<leader>fg` | Live grep across the entire project |
| **File tree sidebar** | `<leader>e` | Toggle Oil file manager on current folder |
| **Jump anywhere on screen** | `s` | Flash jump (type 2 letters, then the target badge) |
| **Floating terminal** | `<leader>t` | Pop open a shell; `Esc Esc` drops back to normal mode |
| **Format code** | `<leader>cf` | Run formatters (stylua/prettier/black; also runs on save) |
| **Code actions / Fixes** | `<leader>ca` | LSP fix / import suggestions |

*(Leader key is **`<Space>`**)*

---

## 📂 Files, Buffers & Windows

### File Navigation (Oil.nvim & fzf-lua)
- **`<leader>e`**: Toggle Oil sidebar for the current file's directory (35 cols on left).
- **`<leader>E`**: Toggle Oil sidebar at the project root.
- **`-`** *(in any buffer)*: Open current directory directly in Oil.
- **`<CR>` on a file in Oil**: Opens the file in the nearest editor split.
- **Editing with Oil**: You can edit filenames, create files (`o`), and delete lines (`dd`) just like normal text! Type `:w` to apply your changes to the filesystem.
- **`nvim <folder>`**: Automatically launches the dashboard with the folder sidebar already open.

### Buffers & Finding
- **`<leader>ff`**: Find files by name
- **`<leader>fg`**: Live grep file contents
- **`<leader>fb`**: Switch between active buffers
- **`<leader>fh`**: Search Neovim help tags
- **`]b` / `[b`** *(or `<leader>bn` / `<leader>bp`)*: Next / previous buffer
- **`<leader>bd`**: Close current buffer safely (keeps your window layout intact)

### Windows & Splits
- **`<C-h>` / `<C-j>` / `<C-k>` / `<C-l>`**: Jump left, down, up, right between splits.
- Standard Vim commands work as usual: `:sp` (horizontal), `:vsp` (vertical).

---

## ⚡ Moving Around (Flash.nvim)

> ⚠️ Flash overrides standard `s` / `S`. To substitute text, use `cl` (for 1 character) or `cc` (for line).

- **`s`**: Jump anywhere. Type 2 characters, then hit the highlighted badge letter to leap directly there.
- **`S`**: Treesitter syntax node selection. Repeatedly press to expand selection to enclosing function, block, or statement.
- **`[c`**: Jump up to enclosing context header (sticky function/class header line at top).
- **`<C-d>` / `<C-u>`**: Half-page scroll (automatically keeps cursor centered).
- **`n` / `N`**: Next / prev search match (automatically keeps cursor centered).
- **`j` / `k`**: Wrap-aware line movement (moves visual lines, not skipping wrapped lines).

---

## 🧠 Coding, LSP & Diagnostics

Format-on-save is **always on** (via `conform.nvim`), and linting runs automatically on save/leave insert mode.

### Navigation & Refactoring
- **`K`**: Hover docs & type signatures.
- **`<leader>gd`**: Go to definition (fzf picker).
- **`<leader>gr`**: Go to references (fzf picker).
- **`<leader>ca`**: Code actions / quick fixes.
- **`<leader>rn`**: Rename symbol across file/workspace.
- **`<leader>cf`**: Force format buffer manually.
- **`<leader>ui`**: Toggle LSP inlay type hints.

### Diagnostics & Errors
Virtual diagnostic lines appear only under the active line to avoid visual clutter.
- **`[d` / `]d`**: Jump to previous / next diagnostic.
- **`<leader>de`**: Open floating details for diagnostic on current line.
- **`<leader>fd`**: Filter buffer diagnostics in fzf.
- **`<leader>xx`**: Toggle Trouble workspace diagnostics panel.
- **`<leader>xb`**: Toggle Trouble current buffer diagnostics.
- **`<leader>xs`**: Toggle document symbol outline (functions, classes).

---

## ✨ Autocompletion & Snippets (blink.cmp + LuaSnip)

The completion menu appears automatically as you type (combining LSP, filepaths, buffer words, and snippets).

| Key | Action |
|:---|:---|
| **`<C-n>` / `<C-p>`** | Select next / previous item |
| **`<CR>`** or **`<C-y>`** | Accept selected suggestion |
| **`<C-space>`** | Open completion menu (press again to toggle documentation) |
| **`<C-e>`** | Close completion menu |
| **`<Tab>` / `<S-Tab>`** | Jump forward / backward through snippet placeholders (LuaSnip) |

---

## 🌿 Git Tools

### Hunk Navigation & Staging
- **`[h` / `]h`**: Jump to previous / next changed hunk.
- **`<leader>hs`**: Stage hunk under cursor (also works on visual selection).
- **`<leader>hr`**: Reset / discard hunk under cursor.
- **`<leader>hp`**: Preview hunk diff inline.
- **`<leader>hb`**: Show git blame line with full commit details.

### Git UIs
- **`<leader>gg`**: Open **Neogit** (full-featured Magit-style interactive Git client).
- **`<leader>gv`**: Open **Diffview** (side-by-side git diff interface).
- **`<leader>gf`**: Git file history for current file.
- **`<leader>gF`**: Entire repository git history.

---

## ✂️ Editing Superpowers (mini.nvim)

- **Comments (`mini.comment`)**:
  - `gcc`: Toggle comment for current line.
  - `gc`: Toggle comment for visual selection.
- **Surround (`mini.surround`)**:
  - `saiw"`: Surround word with quotes `""`.
  - `sd"`: Delete surrounding quotes `""`.
  - `sr"'`: Replace surrounding `"` with `'`.
- **Move Lines (`mini.move`)**:
  - `<M-h>`, `<M-j>`, `<M-k>`, `<M-l>` in Visual mode to drag selections in any direction.
- **Text Objects (`mini.ai`)**:
  - Enhanced inner/around motions: `af`/`if` (function), `aa`/`ia` (argument), `aq`/`iq` (any quote).
- **Safe Paste & Delete**:
  - `<leader>p` *(Visual mode)*: Paste without clobbering your register.
  - `<leader>X` *(Normal or Visual)*: Delete into black hole register (doesn't overwrite yanked text).

---

## 🧰 Sessions, History & Terminal

- **`<leader>t`**: Toggle floating terminal (`Esc Esc` returns to normal mode, leaving single `Esc` for CLI programs).
- **`<leader>uu`**: Toggle Undotree visual undo branch history.
- **`<leader>qs`**: Save current session.
- **`<leader>ql`**: Restore last session.
- **`<leader>qS`**: Select from saved sessions.
- **`<leader>qd`**: Disable session saving for current exit.
- **`<leader>nh`**: View notification history.

---

## 📦 Package Management & Maintenance

This configuration uses Neovim's native package manager (`vim.pack`).

- **Update Plugins**: Inside Neovim, run:
  ```vim
  :lua vim.pack.update()
  ```
  Review the updates in the opened tabpage. Type `:w` to confirm and update the lockfile (`nvim-pack-lock.json`), or `:q` to discard.
- **Health Check**: Run `:checkhealth` anytime to verify all LSPs, linters, tools, and plugins are healthy.
