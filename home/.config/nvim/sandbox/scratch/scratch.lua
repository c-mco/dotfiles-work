-- Lua scratch — LSP active, mess around freely
-- Good for: folding (zM/zR/za), surround, text objects, commenting

local M = {}

-- FOLD: press zM to close all folds, zj to jump between them, zo to open one

function M.greet(name)
	return "hello, " .. name
end

function M.add(a, b)
	return a + b
end

function M.process(items)
	local results = {}
	for i, v in ipairs(items) do
		if type(v) == "string" then
			results[i] = M.greet(v)
		else
			results[i] = M.add(v, 10)
		end
	end
	return results
end

function M.nested_example()
	local data = {
		users = { "alice", "bob", "carol" },
		scores = { 42, 87, 15 },
	}
	for _, name in ipairs(data.users) do
		for _, score in ipairs(data.scores) do
			if score > 50 then
				print(name .. " passed with " .. score)
			end
		end
	end
end

-- SURROUND practice: put cursor on a word below and try saiwb, saiw", sr"', sd"
local targets = { "hello", "world", "foo", "bar" }

-- COMMENT practice: try gcc on a line, gcip on this paragraph, gc on a visual selection
-- The quick brown fox jumps over the lazy dog.
-- Pack my box with five dozen liquor jugs.

-- TEXT OBJECTS practice: try vif (select function), daa (delete argument), cib (change in parens)
local result = M.process(targets)
print(M.greet("world"))
print(M.add(1, 2))

return M
