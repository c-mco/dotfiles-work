# 07 — Git (Gitsigns)

## Terminal git refresher — commands worth keeping in muscle memory

These run in the floating terminal (`<leader>t`):

| Command | Action |
|---------|--------|
| `git status` | What's changed |
| `git diff` | Unstaged changes |
| `git diff --staged` | Staged changes |
| `git log --oneline -20` | Recent commits at a glance |
| `git log --oneline --graph` | Branch history as ASCII graph |
| `git stash` / `git stash pop` | Stash and restore uncommitted changes |
| `git blame {file}` | Who changed each line and when |
| `git show {hash}` | Show a specific commit |
| `git checkout -` | Switch to the previous branch |

---

Gitsigns adds git change indicators to the sign column and lets you work with individual hunks
(contiguous blocks of changes) without leaving Neovim.

**Note:** these features only work inside a git repository. The nvim config directory is not a
git repo, so to test this properly, open a file from one of your actual projects.

---

## Sign column indicators

Once you're in a tracked file, the left gutter shows a coloured bar next to changed lines.
Green = added, yellow/orange = changed, red = deleted. The exact symbols depend on your
terminal colours, but they're always in the sign column to the left of line numbers.

---

## Hunk navigation

A "hunk" is a contiguous block of changes. All bindings use `h` (**h**unk) as the second key.

| Key | Action |
|-----|--------|
| `]h` | Jump to next hunk |
| `[h` | Jump to prev hunk |
| `<leader>hp` | Preview the hunk in a float |

**Try it:** make a change to a tracked file, then press `]h` to jump to the hunk and
`<leader>hp` to preview it.

---

## Staging & resetting

You can stage or reset individual hunks without touching the terminal.

| Key | Mnemonic | Action |
|-----|----------|--------|
| `<leader>hs` | **h**unk **s**tage | Stage hunk under cursor |
| `<leader>hr` | **h**unk **r**eset | Reset hunk to HEAD (discard changes) |

**Workflow:** make some changes across a file → use `]h`/`[h` to navigate →
`<leader>hs` to stage only the hunks you want → commit from the terminal (`<leader>t`).

---

## Blame

| Key | Mnemonic | Action |
|-----|----------|--------|
| `<leader>hb` | **h**unk **b**lame | Show full blame for current line in a float |

`<leader>hb` shows the full commit message, author, and date in a floating window.

---

## Neogit

`<leader>gg` opens Neogit — a Magit-style interactive git UI. From it you can stage files,
commit, rebase, push, and more without touching the terminal.

---

## Diffview

Diffview gives a split diff view and full file history browser.

| Key | Action |
|-----|--------|
| `<leader>gv` | Open Diffview (staged + unstaged changes) |
| `<leader>gf` | File history for the current file |
| `<leader>gF` | File history for the entire repo |

Inside Diffview, `q` closes the panel. Use standard vim motion to navigate the file list.

---

**Next:** `08_terminal.md`
