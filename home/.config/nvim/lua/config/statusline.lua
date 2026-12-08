local branch_cache = {} -- dir -> { branch = string, time = ms }

local function git_branch()
	local dir = vim.fn.expand("%:p:h")
	if dir == "" or dir:find("://") then
		dir = vim.fn.getcwd()
	end
	local now = vim.uv.now()
	local entry = branch_cache[dir]
	if not entry or now - entry.time > 5000 then
		branch_cache[dir] = { branch = entry and entry.branch or "", time = now }
		vim.system({ "git", "-C", dir, "branch", "--show-current" }, { text = true }, function(result)
			branch_cache[dir].branch = (result.code == 0) and result.stdout:gsub("\n", "") or ""
		end)
	end
	local branch = branch_cache[dir].branch
	return branch ~= "" and (" \u{e725} " .. branch .. " ") or ""
end

local function file_type()
	local ft = vim.bo.filetype
	local icons = {
		lua = "\u{e620} ",
		python = "\u{e73c} ",
		javascript = "\u{e74e} ",
		typescript = "\u{e628} ",
		html = "\u{e736} ",
		css = "\u{e749} ",
		json = "\u{e60b} ",
		markdown = "\u{e73e} ",
		vim = "\u{e62b} ",
		sh = "\u{f489} ",
		rust = "\u{e7a8} ",
		go = "\u{e724} ",
		dockerfile = "\u{f308} ",
		yaml = "\u{f481} ",
	}
	return (icons[ft] or " \u{f15b} ") .. ft
end

local function file_size()
	local size = vim.fn.getfsize(vim.fn.expand("%"))
	if size < 0 then
		return ""
	end
	local s = size < 1024 and size .. "B"
		or (size < 1048576 and string.format("%.1fK", size / 1024) or string.format("%.1fM", size / 1048576))
	return " \u{f016} " .. s .. " "
end

local function mode_icon()
	local m = vim.fn.mode()
	local modes = {
		n = " \u{f121}  NORMAL",
		i = " \u{f11c}  INSERT",
		v = " \u{f0168} VISUAL",
		V = " \u{f0168} V-LINE",
		["\22"] = " \u{f0168} V-BLOCK",
		c = " \u{f120} COMMAND",
		t = " \u{f120} TERMINAL",
	}
	return modes[m] or (" \u{f059} " .. m)
end

_G.mode_icon = mode_icon
_G.git_branch = git_branch
_G.file_type = file_type
_G.file_size = file_size

vim.api.nvim_create_autocmd({ "WinEnter", "BufEnter" }, {
	callback = function()
		vim.opt_local.statusline = table.concat({
			"  ",
			"%#StatusLineBold#",
			"%{v:lua.mode_icon()}",
			"%#StatusLine#",
			" \u{e0b1} %f %h%m%r",
			"%{v:lua.git_branch()}",
			"\u{e0b1} ",
			"%{v:lua.file_type()}",
			"\u{e0b1} ",
			"%{v:lua.file_size()}",
			"%=",
			" \u{f017} %l:%c  %P ",
		})
	end,
})
vim.api.nvim_set_hl(0, "StatusLineBold", { bold = true })
