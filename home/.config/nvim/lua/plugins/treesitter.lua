-- nvim-treesitter archived 2026-04-03; native treesitter APIs used instead.
-- Only parsers bundled with Neovim exist on a fresh machine; other filetypes
-- fall back to regex syntax highlighting. Parsers live in
-- ~/.local/share/nvim/site/parser/, queries in site/queries/.
-- For a NEW language: compile the grammar to site/parser/<lang>.so and copy its
-- queries from the nvim-treesitter repo into site/queries/<lang>/ (or
-- temporarily packadd the archived nvim-treesitter and run :TSInstall <lang>).
vim.api.nvim_create_autocmd("FileType", {
	callback = function(args)
		pcall(vim.treesitter.start, args.buf)
	end,
})
