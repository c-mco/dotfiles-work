#!/bin/bash
# Restore all sandbox demo files to their original state.
# Run this after practicing formatting, Oil operations, etc.

SANDBOX="$(cd "$(dirname "$0")" && pwd)"

rsync -a --delete "$SANDBOX/.templates/06_lsp/" "$SANDBOX/06_lsp/"
rsync -a --delete "$SANDBOX/.templates/05_oil/" "$SANDBOX/05_oil/"

echo "sandbox reset"
