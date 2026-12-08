require("conform").setup({
	formatters_by_ft = {
		lua             = { "stylua" },
		python          = { "black" },
		javascript      = { "prettierd", "prettier", stop_after_first = true },
		typescript      = { "prettierd", "prettier", stop_after_first = true },
		typescriptreact = { "prettierd", "prettier", stop_after_first = true },
		html            = { "prettierd", "prettier", stop_after_first = true },
		css             = { "prettierd", "prettier", stop_after_first = true },
		sh              = { "shfmt" },
		java            = { "google-java-format" },
	},
	formatters = {
		prettierd = {
			env = { NO_COLOR = "1" },
		},
	},
	format_on_save = { timeout_ms = 2000 },
	notify_no_formatters = true,
})

vim.keymap.set({ "n", "v" }, "<leader>cf", function()
	require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Format buffer" })

local lint = require("lint")
lint.linters_by_ft = {
	python          = { "ruff" },
	javascript      = { "eslint_d" },
	typescript      = { "eslint_d" },
	typescriptreact = { "eslint_d" },
	sh              = { "shellcheck" },
	markdown        = { "markdownlint" },
}
vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
	callback = function() lint.try_lint() end,
})
