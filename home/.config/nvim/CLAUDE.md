# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Structure

```
~/.config/nvim/
├── init.lua                    ← thin entry point
└── lua/
    ├── config/
    │   ├── options.lua         ← vim.opt settings
    │   ├── statusline.lua      ← custom statusline (Nerd Font icons, git branch)
    │   ├── keymaps.lua         ← leader + core keymaps, oil sidebar toggle
    │   └── autocmds.lua        ← checktime, TextYankPost
    ├── plugins.lua             ← vim.pack.add declarations + packadd
    └── plugins/
        ├── theme.lua           ← gruvbox (hard contrast, dim_inactive) + FloatBorder accent
        ├── starter.lua         ← mini.starter + diagonal gradient animation
        ├── mini.lua            ← all mini.nvim modules + mini.clue groups
        ├── treesitter.lua      ← FileType autocmd for treesitter
        ├── lsp.lua             ← mason, LspAttach keymaps, blink.cmp, LuaSnip
        ├── format.lua          ← conform.nvim (format-on-save) + nvim-lint
        ├── git.lua             ← gitsigns + hunk keymaps, neogit, diffview
        ├── ui.lua              ← oil.nvim, fzf-lua, undotree
        ├── nav.lua             ← flash.nvim + treesitter-context
        ├── trouble.lua         ← trouble.nvim diagnostics/symbols lists
        ├── session.lua         ← persistence.nvim sessions
        └── terminal.lua        ← floating terminal toggle
```

## Plugin Manager

Uses Neovim's native `vim.pack` (requires Neovim 0.12+). All plugins are declared together in `lua/plugins.lua` via `vim.pack.add({...})` with GitHub URLs, then loaded with `packadd`. The lock file `nvim-pack-lock.json` tracks exact revisions.

To update plugins: use `:help vim.pack` for native commands.

## Key Plugins

| Plugin | Purpose |
|--------|---------|
| `gruvbox.nvim` | Colorscheme with transparency support |
| `Native Treesitter` | Syntax highlighting and folding (native API + grammars) |
| `oil.nvim` | File explorer (sidebar via `<leader>e`, default netrw replacement) |
| `fzf-lua` | Fuzzy finding (files, grep, buffers, diagnostics) |
| `mini.nvim` | Collection: ai, comment, move, surround, cursorword, indentscope, pairs, trailspace, bufremove, notify, icons, clue |
| `gitsigns.nvim` | Git indicators and hunk navigation |
| `nvim-lspconfig` + `mason.nvim` | LSP setup and server installation |
| `blink.cmp` (v1.0+) | Completion |
| `LuaSnip` | Snippets |
| `conform.nvim` + `nvim-lint` | Formatting (format-on-save) and linting |

## LSP Servers

lua_ls, pyright, bashls, ts_ls (TypeScript), cssls, html, emmet_ls, jsonls, tailwindcss, jdtls (Java)

Formatters run through conform.nvim (stylua, black, prettierd, shfmt, google-java-format); linters through nvim-lint (ruff, eslint_d, shellcheck, markdownlint).

Format-on-save is always enabled (conform's `format_on_save` in `lua/plugins/format.lua`).

## Key Architectural Patterns

- **Theme**: gruvbox with hard contrast and `dim_inactive`; no transparency. `FloatBorder` accented orange; `vim.o.winborder = "rounded"` gives all floats a border.
- **Statusline**: Fully custom (no plugin) in `lua/config/statusline.lua`. Git branch cached 5s. Functions exposed via `_G` for vimscript statusline expressions.
- **Leader key**: `<Space>`
- **Keymaps**: `j`/`k` wrap-aware. `<leader>e` oil sidebar. `<leader>f*` fzf. `<leader>g*` LSP goto. `<leader>h*` git hunks. `<leader>b*` buffers. `<leader>d*` diagnostics. `<leader>t` terminal. `<leader>uu` undotree. `<leader>x*` trouble. `<leader>q*` sessions.
- **Oil sidebar**: `<leader>e` toggles a 35-col `topleft vsplit`. `<CR>` on a file opens it in the nearest non-oil window.
- **mini.clue**: Group labels configured for all `<leader>` prefix groups. Trigger delay 300ms.
