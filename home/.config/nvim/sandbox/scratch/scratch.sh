#!/bin/bash
# Bash scratch file — mess around freely, LSP is active

greet() {
	local name="$1"
	echo "hello, $name"
}

add() {
	echo $(($1 + $2))
}

items=("one" "two" "three")
for i in "${!items[@]}"; do
	echo "$i ${items[$i]}"
done

greet "world"
add 1 2
