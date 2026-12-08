#!/usr/bin/env bash

set -euo pipefail

# Detect OS
os=$(uname)

if [[ "$os" == "Darwin" ]]; then
  # macOS: APFS user data volume
  read -r _ _ _ avail_g percent _ < <(df -g /System/Volumes/Data | awk 'NR==2 {print $1, $2, $3, $4, $5, $6}')
elif [[ "$os" == "Linux" ]]; then
  # Linux: root volume
  read -r _ _ _ avail_g percent _ < <(df -h / | awk 'NR==2 {print $1, $2, $3, $4, $5, $6}')
else
  echo "❌ Unsupported OS: $os"
  exit 1
fi

# Strip % sign
used_pct="${percent%\%}"
free_pct=$((100 - used_pct))

# Build usage bar
total_blocks=6
filled_blocks=$((used_pct * total_blocks / 100))

bar=""
for ((i = 0; i < total_blocks; i++)); do
  if ((i < filled_blocks)); then
    bar+="█"
  else
    bar+="▒"
  fi
done

# Gruvbox-style color
if ((free_pct < 10)); then
  color="colour167" # red
elif ((free_pct < 25)); then
  color="colour172" # orange
else
  color="colour142" # green
fi

# Nerd Font disk glyph (Font Awesome U+F0A0)
glyph=""

# Final tmux-compatible output
echo "#[fg=$color]$glyph $bar ${used_pct}% ${avail_g}G free"
