local starter = require("mini.starter")
local logos = dofile(vim.fn.stdpath("config") .. "/logo.lua")

-- Gruvbox palette: red → orange → yellow → green → aqua → blue → purple
local grad_colors = { "#fb4934", "#fe8019", "#fabd2f", "#b8bb26", "#8ec07c", "#83a598", "#d3869b" }
local grad_hls = {}
for i, c in ipairs(grad_colors) do
	local name = "CamGrad" .. i
	vim.api.nvim_set_hl(0, name, { fg = c })
	grad_hls[i] = name
end

local band_size = 5 -- character columns per colour band
local anim_ns = vim.api.nvim_create_namespace("cam_anim")
local anim_timer = nil
local anim_header_rows = nil -- cached so stop_anim can restore original text

local function stop_anim(buf)
	if anim_timer then
		anim_timer:stop()
		anim_timer:close()
		anim_timer = nil
	end
	if buf and anim_header_rows and vim.api.nvim_buf_is_valid(buf) then
		vim.bo[buf].modifiable = true
		for _, row_data in ipairs(anim_header_rows) do
			vim.api.nvim_buf_set_lines(buf, row_data.idx, row_data.idx + 1, false, { row_data.orig })
		end
		vim.api.nvim_buf_clear_namespace(buf, anim_ns, 0, -1)
		vim.bo[buf].modifiable = false
	end
	anim_header_rows = nil
end

-- Content hook: split header into per-character units with initial static gradient
local function diagonal_header_hook(content)
	local row = 0
	for _, line in ipairs(content) do
		local new_units, is_header = {}, false
		for _, unit in ipairs(line) do
			if unit.type == "header" then
				is_header = true
				local col = 0
				for char in unit.string:gmatch("[%z\1-\127\194-\253][\128-\191]*") do
					local ci = (math.floor((row + col) / band_size) % #grad_hls) + 1
					table.insert(new_units, { string = char, type = "header", hl = grad_hls[ci] })
					col = col + 1
				end
			else
				table.insert(new_units, unit)
			end
		end
		if is_header then
			for k in pairs(line) do line[k] = nil end
			for i, u in ipairs(new_units) do line[i] = u end
			row = row + 1
		end
	end
	return content
end

local function start_anim(buf)
	stop_anim(nil) -- clean up any previous timer without touching old buf

	-- Cache original header lines (before any uppercase modification)
	anim_header_rows = {}
	for i, line in ipairs(vim.api.nvim_buf_get_lines(buf, 0, -1, false)) do
		if line:match("Recent files") or line:match("Actions") then break end
		if line:match("%S") then
			table.insert(anim_header_rows, { idx = i - 1, orig = line })
		end
	end

	local offset = 0
	local cycle = #grad_hls * band_size

	anim_timer = vim.uv.new_timer()
	anim_timer:start(100, 100, vim.schedule_wrap(function()
		if not vim.api.nvim_buf_is_valid(buf) then
			stop_anim(nil)
			return
		end
		offset = (offset + 1) % cycle
		vim.api.nvim_buf_clear_namespace(buf, anim_ns, 0, -1)
		vim.bo[buf].modifiable = true
		for ri, row_data in ipairs(anim_header_rows) do
			-- Build new line: uppercase chars on the diagonal wave crest
			local new_chars, char_col = {}, 0
			for char in row_data.orig:gmatch("[%z\1-\127\194-\253][\128-\191]*") do
				local diag = ri + char_col + offset
				if (diag % band_size) == 0 and char:match("%a") then
					table.insert(new_chars, char:upper())
				else
					table.insert(new_chars, char)
				end
				char_col = char_col + 1
			end
			local new_line = table.concat(new_chars)
			vim.api.nvim_buf_set_lines(buf, row_data.idx, row_data.idx + 1, false, { new_line })
			-- Color extmarks over the new text
			local byte_col = 0
			char_col = 0
			for char in new_line:gmatch("[%z\1-\127\194-\253][\128-\191]*") do
				if char ~= " " then
					local ci = (math.floor((ri + char_col + offset) / band_size) % #grad_hls) + 1
					vim.api.nvim_buf_set_extmark(buf, anim_ns, row_data.idx, byte_col, {
						end_col = byte_col + #char,
						hl_group = grad_hls[ci],
						priority = 200,
					})
				end
				byte_col = byte_col + #char
				char_col = char_col + 1
			end
		end
		vim.bo[buf].modifiable = false
	end))
end

vim.api.nvim_create_autocmd("User", {
	pattern = "MiniStarterOpened",
	callback = function(ev)
		start_anim(ev.buf)
		vim.api.nvim_create_autocmd({ "BufLeave", "BufWipeout" }, {
			buffer = ev.buf,
			once = true,
			callback = function() stop_anim(ev.buf) end,
		})
	end,
})

-- `nvim <dir>`: show the dashboard focused with an oil sidebar instead of
-- full-page oil. Scheduled so it runs after oil's own VimEnter hijack.
vim.api.nvim_create_autocmd("VimEnter", {
	callback = function()
		-- oil may have already renamed the arg buffer to an oil:// URL
		local dir = vim.fn.argv(0):gsub("^oil://", "")
		if vim.fn.argc() ~= 1 or vim.fn.isdirectory(dir) ~= 1 then return end
		vim.schedule(function()
			vim.cmd.cd(dir)
			starter.open()
			vim.cmd("topleft vsplit")
			vim.api.nvim_win_set_width(0, 35)
			vim.wo.winfixwidth = true
			require("oil").open(vim.fn.getcwd())
			vim.cmd.wincmd("p")
		end)
	end,
})

starter.setup({
	evaluate_single = true,
	header = logos.doh,
	items = {
		starter.sections.recent_files(7, true, false),
		{
			{ name = "Find file",          action = "lua require('fzf-lua').files()",             section = "Actions" },
			{ name = "Live grep",          action = "lua require('fzf-lua').live_grep()",         section = "Actions" },
			{ name = "Buffers",            action = "lua require('fzf-lua').buffers()",           section = "Actions" },
			{ name = "New buffer",         action = "enew",                                       section = "Actions" },
			{ name = "Sandbox tutorials",  action = "cd ~/.config/nvim/sandbox | edit README.md", section = "Actions" },
			{ name = "Quickstart guide",   action = "edit ~/.config/nvim/QUICKSTART.md",          section = "Actions" },
			{ name = "Config",             action = "edit ~/.config/nvim/init.lua",               section = "Actions" },
			{ name = "Quit",               action = "qa",                                         section = "Actions" },
		},
	},
	content_hooks = {
		diagonal_header_hook,
		starter.gen_hook.adding_bullet("  "),
		starter.gen_hook.aligning("center", "center"),
	},
	footer = "",
})
