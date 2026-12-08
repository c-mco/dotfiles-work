# FORMATTING: save this file with :w — black will auto-reformat the messy code below

import os
import sys  # LINTING: flake8 should flag this as unused — hover K or <leader>d to see it

# HOVER:      press K on `greet` to see its signature
# DEFINITION: put cursor on `greet` in the print() below and press <leader>gd
# REFERENCES: press <leader>fr on `greet` to see all usages
# RENAME:     press <leader>rn on `greet` to rename it everywhere
def greet(name:str)->str:
    return "hello, "+name   # black will fix spacing on :w

# DIAGNOSTICS: <leader>d shows diagnostic under cursor, <leader>D shows all on line
# NEXT/PREV:   <leader>nd / <leader>pd to jump between diagnostics

x = {"key":   "value",   "another":   "thing"}  # black will fix spacing on :w

print(greet("world"))
print(os.path.join("/tmp", "foo"))   # HOVER: press K on `path` or `join` to see docs
