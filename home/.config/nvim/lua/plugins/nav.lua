require("flash").setup({})

-- s/S override native substitute; use cl/cc instead if needed
vim.keymap.set({ "n", "x", "o" }, "s", function() require("flash").jump() end, { desc = "Flash jump" })
vim.keymap.set({ "n", "x", "o" }, "S", function() require("flash").treesitter() end, { desc = "Flash treesitter" })
vim.keymap.set("o", "r", function() require("flash").remote() end, { desc = "Flash remote" })
vim.keymap.set({ "o", "x" }, "R", function() require("flash").treesitter_search() end, { desc = "Flash treesitter search" })
vim.keymap.set("c", "<C-s>", function() require("flash").toggle() end, { desc = "Toggle flash search" })

require("treesitter-context").setup({
	max_lines = 3,
	trim_scope = "outer",
})
vim.keymap.set("n", "[c", function() require("treesitter-context").go_to_context() end, { desc = "Go to context" })
