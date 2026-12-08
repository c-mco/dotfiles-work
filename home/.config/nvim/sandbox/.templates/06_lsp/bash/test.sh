#!/bin/bash
# FORMATTING: save this file with :w — shfmt will auto-reformat the messy code below

# LINTING:    shellcheck should flag $UNDEFINED_VAR below — <leader>d to see the diagnostic
# HOVER:      press K on a builtin like `echo` (bashls may have limited hover)
echo $UNDEFINED_VAR

# DEFINITION: put cursor on `greet` in the call below and press <leader>gd
# REFERENCES: press <leader>fr on `greet` to see all usages
# RENAME:     press <leader>rn on `greet` to rename it everywhere
function greet {
	local name=$1
	echo "hello, $name"
}

# DIAGNOSTICS: <leader>d shows diagnostic under cursor, <leader>D shows all on line
# NEXT/PREV:   <leader>nd / <leader>pd to jump between diagnostics

# badly formatted — :w will fix all of this via shfmt:
if [ "$1" == "world" ]; then
	greet "$1"
fi

greet "world"
