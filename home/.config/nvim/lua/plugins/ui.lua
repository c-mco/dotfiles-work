require("oil").setup({
	default_file_explorer = true,
	view_options = { show_hidden = true },
	keymaps = {
		["<CR>"] = {
			desc = "Open file",
			callback = function()
				local oil = require("oil")
				local entry = oil.get_cursor_entry()
				if not entry or entry.type == "directory" then
					oil.select()
					return
				end
				local dir = oil.get_current_dir()
				if not dir then oil.select(); return end
				local path = dir .. entry.name
				local cur = vim.api.nvim_get_current_win()
				for _, win in ipairs(vim.api.nvim_list_wins()) do
					if win ~= cur and vim.bo[vim.api.nvim_win_get_buf(win)].filetype ~= "oil" then
						vim.api.nvim_set_current_win(win)
						vim.cmd("edit " .. vim.fn.fnameescape(path))
						return
					end
				end
				oil.select()
			end,
		},
	},
})

require("fzf-lua").setup({
	winopts = {
		height = 0.85,
		width = 0.85,
		row = 0.35,
		col = 0.50,
		border = "rounded",
		preview = {
			border = "border",
			layout = "flex",
			flip_columns = 120,
			vertical = "down:45%",
			horizontal = "right:50%",
		},
	},
	keymap = {
		fzf = {
			["ctrl-q"] = "select-all+accept",
		},
	},
})

require("fzf-lua").register_ui_select()

vim.keymap.set("n", "<leader>uu", "<cmd>UndotreeToggle<CR>", { desc = "Toggle undo tree" })

require("render-markdown").setup({ latex = { enabled = false } })
