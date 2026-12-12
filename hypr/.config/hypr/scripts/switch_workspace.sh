#!/usr/bin/env bash
# switch_workspace.sh [next|prev]
set -euo pipefail

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
target=$("$script_dir/workspace_cycle.sh" "${1:-next}")

hyprctl dispatch "hl.dsp.focus({ workspace = $target })" >/dev/null
