#!/usr/bin/env bash
# Resolve the next/prev workspace target for the smart switch/move bindings.
# Prints a Lua-ready argument: a number, or 'name:<letter>'.
# Usage: workspace_cycle.sh [next|prev]
set -euo pipefail

dir="${1:-next}"
if [[ "$dir" != "next" && "$dir" != "prev" ]]; then
    echo "usage: $0 [next|prev]" >&2
    exit 1
fi

json=$(hyprctl workspaces -j 2>/dev/null || printf '[]')
active_json=$(hyprctl activeworkspace -j 2>/dev/null || printf '{}')
active_name=$(jq -r '.name // empty' <<<"$active_json" | sed 's/^name://')

# Named workspaces have a word as their name (t, w, ...); numbered ones use digits.
mapfile -t named < <(jq -r '.[] | .name | sub("^name:"; "") | select(test("^[0-9]+$") | not)' <<<"$json" | sort -u)

if [[ "$active_name" =~ ^[0-9]+$ ]]; then
    # Numbered workspaces: walk occupied ids, visit the first empty one, then wrap.
    mapfile -t occupied < <(jq -r '.[] | select(.windows > 0) | .name | select(test("^[0-9]+$")) | tonumber' <<<"$json" | sort -n)
    if ((${#occupied[@]} == 0)); then
        min=1
        max=1
    else
        min=${occupied[0]}
        max=${occupied[-1]}
    fi
    active=$((10#$active_name))
    if [[ "$dir" == "next" ]]; then
        if ((active >= max + 1)); then target=$min; else target=$((active + 1)); fi
    else
        if ((active <= min)); then target=$((max + 1)); else target=$((active - 1)); fi
    fi
    printf '%s\n' "$target"
    exit 0
fi

# Named workspace: cycle through the letter workspaces in alphabetical order.
if ((${#named[@]} == 0)); then
    printf "'name:%s'\n" "${active_name:-a}"
    exit 0
fi

idx=-1
for i in "${!named[@]}"; do
    if [[ "${named[$i]}" == "$active_name" ]]; then
        idx=$i
        break
    fi
done
((idx < 0)) && idx=0

if [[ "$dir" == "next" ]]; then
    idx=$(((idx + 1) % ${#named[@]}))
else
    idx=$(((idx - 1 + ${#named[@]}) % ${#named[@]}))
fi
printf "'name:%s'\n" "${named[$idx]}"
