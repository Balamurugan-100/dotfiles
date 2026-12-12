#!/usr/bin/env bash
# cycle_window.sh [next|prev]
# Focus the next/previous window across all workspaces (not just this one).
set -euo pipefail

dir="${1:-next}"
mapfile -t addrs < <(hyprctl clients -j 2>/dev/null | jq -r '.[].address')
((${#addrs[@]} > 0)) || exit 0

active=$(hyprctl activewindow -j 2>/dev/null | jq -r '.address // empty')
idx=-1
for i in "${!addrs[@]}"; do
    if [[ "${addrs[$i]}" == "$active" ]]; then
        idx=$i
        break
    fi
done
((idx < 0)) && idx=0

if [[ "$dir" == "next" ]]; then
    idx=$(((idx + 1) % ${#addrs[@]}))
else
    idx=$(((idx - 1 + ${#addrs[@]}) % ${#addrs[@]}))
fi

hyprctl dispatch "hl.dsp.focus({ window = 'address:${addrs[$idx]}' })" >/dev/null
