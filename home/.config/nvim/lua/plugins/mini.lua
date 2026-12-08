require("mini.icons").setup({})
require("mini.icons").mock_nvim_web_devicons()
require("mini.notify").setup({})
require("mini.cursorword").setup({})
require("mini.indentscope").setup({})

local hipatterns = require("mini.hipatterns")
hipatterns.setup({
	highlighters = {
		hex_color = hipatterns.gen_highlighter.hex_color(),
	},
})

local miniclue = require("mini.clue")
miniclue.setup({
	triggers = {
		{ mode = "n", keys = "<Leader>" },
		{ mode = "x", keys = "<Leader>" },
		{ mode = "n", keys = "g" },
		{ mode = "n", keys = "[" },
		{ mode = "n", keys = "]" },
		{ mode = "n", keys = "<C-w>" },
		{ mode = "i", keys = "<C-x>" },
	},
	clues = {
		miniclue.gen_clues.builtin_completion(),
		miniclue.gen_clues.g(),
		miniclue.gen_clues.windows(),
		miniclue.gen_clues.z(),
		{ mode = "n", keys = "<leader>b", desc = "+buffer" },
		{ mode = "n", keys = "<leader>c", desc = "+code" },
		{ mode = "n", keys = "<leader>d", desc = "+diagnostics" },
		{ mode = "n", keys = "<leader>f", desc = "+find" },
		{ mode = "n", keys = "<leader>g", desc = "+goto/git" },
		{ mode = "n", keys = "<leader>h", desc = "+hunks (git)" },
		{ mode = "x", keys = "<leader>h", desc = "+hunks (git)" },
		{ mode = "n", keys = "<leader>n", desc = "+notifications" },
		{ mode = "n", keys = "<leader>q", desc = "+session" },
		{ mode = "n", keys = "<leader>r", desc = "+refactor" },
		{ mode = "n", keys = "<leader>u", desc = "+ui" },
		{ mode = "n", keys = "<leader>x", desc = "+trouble" },
	},
	window = { delay = 300 },
})

require("mini.ai").setup({})
require("mini.comment").setup({})
require("mini.surround").setup({})
require("mini.pairs").setup({})
require("mini.move").setup({})
require("mini.trailspace").setup({})
require("mini.bufremove").setup({})

vim.keymap.set("n", "<leader>bd", function() require("mini.bufremove").delete() end, { desc = "Delete buffer" })

vim.api.nvim_create_autocmd("BufWritePre", {
	callback = function()
		if vim.bo.modifiable then
			require("mini.trailspace").trim()
		end
	end,
})
