require("gitsigns").setup({
	signs = {
		add          = { text = "▎" },
		change       = { text = "▎" },
		delete       = { text = "" },
		topdelete    = { text = "" },
		changedelete = { text = "▎" },
	},
	on_attach = function(buf)
		local gs = require("gitsigns")
		local function map(mode, l, r, desc)
			vim.keymap.set(mode, l, r, { buffer = buf, desc = desc })
		end
		map("n", "]h", function() gs.nav_hunk("next") end, "Next hunk")
		map("n", "[h", function() gs.nav_hunk("prev") end, "Prev hunk")
		map("n", "<leader>hs", gs.stage_hunk, "Stage hunk")
		map("n", "<leader>hr", gs.reset_hunk, "Reset hunk")
		map("n", "<leader>hp", gs.preview_hunk, "Preview hunk")
		map("n", "<leader>hb", function() gs.blame_line({ full = true }) end, "Blame line")
		map("v", "<leader>hs", function() gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, "Stage hunk")
		map("v", "<leader>hr", function() gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, "Reset hunk")
	end,
})

require("neogit").setup({
	integrations = { diffview = true },
})

require("diffview").setup({})

vim.keymap.set("n", "<leader>gg", "<cmd>Neogit<cr>", { desc = "Neogit" })
vim.keymap.set("n", "<leader>gv", "<cmd>DiffviewOpen<cr>", { desc = "Diffview" })
vim.keymap.set("n", "<leader>gf", "<cmd>DiffviewFileHistory %<cr>", { desc = "File history" })
vim.keymap.set("n", "<leader>gF", "<cmd>DiffviewFileHistory<cr>", { desc = "Repo history" })
