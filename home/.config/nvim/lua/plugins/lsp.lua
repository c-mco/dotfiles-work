require("mason").setup()
-- mason-lspconfig v2: automatic_enable (default true) runs vim.lsp.enable()
-- for every installed server, so ensure_installed is the single source of truth
require("mason-lspconfig").setup({
	ensure_installed = {
		"lua_ls", "pyright", "bashls", "ts_ls",
		"cssls", "html", "emmet_ls", "jsonls", "tailwindcss", "jdtls",
	},
})
require("mason-tool-installer").setup({
	ensure_installed = {
		"stylua", "black", "prettierd", "shfmt",
		"ruff", "eslint_d", "shellcheck", "markdownlint",
		"google-java-format",
	},
})

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		local function map(l, r, desc)
			vim.keymap.set("n", l, r, { buffer = ev.buf, desc = desc })
		end
		map("K", vim.lsp.buf.hover, "Hover docs")
		map("<leader>gd", function() require("fzf-lua").lsp_definitions() end, "Go to definition")
		map("<leader>gr", function() require("fzf-lua").lsp_references() end, "Go to references")
		map("<leader>ca", function() require("fzf-lua").lsp_code_actions() end, "Code actions")
		map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
	end,
})

require("blink.cmp").setup({
	keymap = {
		preset = "none",
		["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
		["<C-e>"] = { "hide", "fallback" },
		["<CR>"] = { "accept", "fallback" },
		["<C-y>"] = { "select_and_accept", "fallback" },
		["<C-n>"] = { "select_next", "fallback" },
		["<C-p>"] = { "select_prev", "fallback" },
	},
	completion = {
		list = { selection = { preselect = false, auto_insert = false } },
	},
	appearance = { nerd_font_variant = "mono" },
	signature = { enabled = true },
	sources = {
		default = { "lsp", "path", "buffer", "snippets" },
	},
	snippets = { preset = "luasnip" },
})

require("luasnip.loaders.from_vscode").lazy_load()
require("luasnip.loaders.from_vscode").lazy_load({ paths = { vim.fn.stdpath("config") .. "/snippets" } })

local luasnip = require("luasnip")
vim.keymap.set({ "i", "s" }, "<Tab>", function()
	if luasnip.jumpable(1) then
		luasnip.jump(1)
	else
		vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Tab>", true, false, true), "n", false)
	end
end, { desc = "LuaSnip jump forward / Tab" })
vim.keymap.set({ "i", "s" }, "<S-Tab>", function()
	if luasnip.jumpable(-1) then luasnip.jump(-1) end
end, { desc = "LuaSnip jump backward" })

vim.diagnostic.config({
	signs = true,
	underline = true,
	update_in_insert = false,
	severity_sort = true,
	virtual_text = false,
	virtual_lines = { current_line = true },
	float = { border = "rounded", source = true },
})
