# 08 — Floating Terminal

`<leader>t` opens a centered floating terminal at 80% of your screen. The terminal persists —
closing the float hides it, not kills it. Reopening picks up exactly where you left off,
including any running processes.

---

## Keys

| Key | Action |
|-----|--------|
| `<leader>t` | Toggle float open/closed |
| `<Esc>` | Exit terminal insert mode (goes to normal mode in the terminal buffer) |

You land in insert mode immediately when the float opens — just start typing.
To close the float, press `<leader>t` again (from normal mode or via the normal-mode keymap).

---

## What it's for

Quick commands without losing your place. The split between Neovim and tmux is roughly:

- **Floating terminal** — one-off commands: `git log`, `go test ./...`, `npm run build`, checking a man page
- **Tmux splits** — long-running processes: dev servers, watchers, anything you want to monitor alongside your editor

---

## Pairs well with gitsigns

A natural workflow:

1. Use `]h` / `[h` to navigate hunks, `<leader>hp` to preview them
2. `<leader>hs` to stage the hunks you want — or `<leader>gg` to open Neogit for a full UI
3. `<leader>t` to open the terminal
4. `git commit -m "..."` and push
5. `<leader>t` again to close the terminal and get back to your buffer

You rarely need to leave Neovim for routine git work.

---

## Try it

1. Press `<leader>t` to open the terminal
2. Run `ls -la` — you'll see the sandbox files
3. Press `<Esc>` — you're now in normal mode inside the terminal buffer (useful for copying output)
4. Press `<leader>t` — float closes, you're back in your file

---

**Done!** See `keybinds.md` for a complete reference of every keybind in one place.
