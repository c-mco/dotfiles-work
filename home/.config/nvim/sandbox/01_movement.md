# 01 — Movement

## Vim refresher — movement worth remembering

You know the basics. These are the ones that are easy to forget but save a lot of time:

| Key | Action |
|-----|--------|
| `gg` / `G` | Top / bottom of file |
| `0` / `^` / `$` | Start of line / first non-blank / end of line |
| `w` / `b` / `e` | Next word start / prev word start / word end |
| `W` / `B` / `E` | Same but WORD (whitespace-delimited) |
| `%` | Jump to matching bracket |
| `*` / `#` | Search for word under cursor forward / backward |
| `f{char}` / `F{char}` | Jump to next / prev occurrence of char on line |
| `t{char}` / `T{char}` | Jump to just before next / prev char |
| `;` / `,` | Repeat / reverse last `f`/`t` jump |
| `{` / `}` | Jump to prev / next empty line (paragraph) |
| `gi` | Return to last insert position and enter insert mode |
| `<C-o>` / `<C-i>` | Jump back / forward in the jump list |
| `'.` | Jump to position of last change |

---

## Config enhancements

On top of the above, this config remaps a few things to feel less jarring:

## Centered scrolling

`<C-d>` and `<C-u>` (half-page down/up) are remapped to always keep the cursor centered.
`n` and `N` (next/prev search result) also center after jumping.

**Try it:** search for the word "try" in this file with `/try`, then hit `n` repeatedly.
Notice the view stays centered rather than jumping to the top or bottom.

---

## Wrap-aware j/k

`j` and `k` move by **display lines** when there's no count, but by **real lines** when prefixed
with a count (so `5j` still jumps 5 real lines for relative number jumping).

**Try it:** the line below is very long. Put your cursor on it and press `j` and `k` to move
through it one display line at a time. Then try `2j` — it jumps two real lines.

This is a very long line for practicing wrap-aware movement. It goes on and on intentionally so that it wraps in your terminal and you can feel the difference between display-line movement and real-line movement. Keep pressing j and k on this line.

---

## Indent scope jumping

`[i` and `]i` jump to the top/bottom border of the current indent scope.

**Try it:** open `scratch/scratch.lua` (`<leader>gd` won't work here, use `<leader>ff` to find it),
put your cursor inside a nested block, and press `[i` / `]i` to jump to its boundaries.

---

## Join lines

`J` is remapped to keep the cursor in place after joining (vanilla `J` moves the cursor).

**Try it:** put your cursor on the first of these two lines and press `J`:

first line
second line

---

## Flash — `s` and `S`

Flash replaces hop/leap for instant cursor placement anywhere visible.

**Note:** `s` overrides native substitute (the `s` key). Use `cl` (change a character) or `cc`
(change whole line) instead.

| Key | Action |
|-----|--------|
| `s` | Type a pattern — matching positions get a label. Press the label to jump there. |
| `S` | Highlight treesitter nodes; press a label to jump to that node. |

**Try it:** press `s` then type `try` — all occurrences get labelled. Press the label next to
the one you want and your cursor lands there instantly.

The treesitter-context bar at the top of the window shows which function or class your cursor
is currently inside. Press `[c` to jump up to it.

---

**Next:** `02_editing.md`
