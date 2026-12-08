require("gruvbox").setup({
	contrast = "hard",
	terminal_colors = true,
	dim_inactive = true,
	italic = {
		strings = false,
		comments = true,
		operators = false,
		folds = true,
	},
})
vim.cmd.colorscheme("gruvbox")

vim.api.nvim_set_hl(0, "FloatBorder", { fg = "#fe8019" })
