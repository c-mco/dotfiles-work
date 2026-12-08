local term_buf = nil
local term_win = nil

local function toggle_terminal()
	if term_win and vim.api.nvim_win_is_valid(term_win) then
		vim.api.nvim_win_hide(term_win)
		term_win = nil
		return
	end
	local width = math.floor(vim.o.columns * 0.8)
	local height = math.floor(vim.o.lines * 0.8)
	local opts = {
		relative = "editor",
		width = width,
		height = height,
		row = math.floor((vim.o.lines - height) / 2),
		col = math.floor((vim.o.columns - width) / 2),
		style = "minimal",
		border = "rounded",
	}
	if term_buf and vim.api.nvim_buf_is_valid(term_buf) then
		term_win = vim.api.nvim_open_win(term_buf, true, opts)
	else
		term_buf = vim.api.nvim_create_buf(false, true)
		term_win = vim.api.nvim_open_win(term_buf, true, opts)
		vim.fn.jobstart(os.getenv("SHELL"), { term = true })
	end
	vim.cmd("startinsert")
end

vim.keymap.set("n", "<leader>t", toggle_terminal, { desc = "Toggle floating terminal" })
-- Double Esc leaves terminal mode; single Esc is sent to interactive CLI programs (htop, vi, fzf)
vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })
