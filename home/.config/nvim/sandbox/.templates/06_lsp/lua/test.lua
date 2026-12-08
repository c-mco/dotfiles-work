-- FORMATTING: save this file with :w — stylua will auto-reformat the messy code below

local unused_var = "luacheck should underline this with a warning"   -- LINTING: hover K here, or <leader>d to see the diagnostic

local function greet(name)   -- HOVER: press K on `greet` to see its signature
	return "hello, " .. name
end

-- DEFINITION: put cursor on `greet` below and press <leader>gd to jump to definition above
-- REFERENCES: press <leader>fr on `greet` to see all usages
-- RENAME:     press <leader>rn on `greet` to rename it everywhere
print(greet("world"))

-- DIAGNOSTICS: <leader>d shows diagnostic under cursor, <leader>D shows all on line
-- NEXT/PREV:   <leader>nd / <leader>pd to jump between diagnostics
print(math.abs(-42))   -- HOVER: press K on `abs` to see docs

-- badly formatted — :w will fix all of this via stylua:
local x={1,2,3}
for i,v in ipairs(x) do
print(i,v)
end
