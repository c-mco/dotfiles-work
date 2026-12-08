require("persistence").setup({
	dir = vim.fn.expand(vim.fn.stdpath("state") .. "/sessions/"),
})

vim.keymap.set("n", "<leader>qs", function() require("persistence").save() end, { desc = "Save session" })
vim.keymap.set("n", "<leader>ql", function() require("persistence").load() end, { desc = "Load session" })
vim.keymap.set("n", "<leader>qS", function() require("persistence").select() end, { desc = "Select session" })
vim.keymap.set("n", "<leader>qd", function() require("persistence").stop() end, { desc = "Don't save on exit" })
