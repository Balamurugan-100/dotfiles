#!/usr/bin/env bash
# Apply Rex.app settings from settings.conf to macOS user defaults.
# Usage: ./apply_settings.sh
# Restart Rex.app afterwards for changes to take full effect.
set -euo pipefail

DOMAIN="com.superlogical.rex"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONF="$SCRIPT_DIR/settings.conf"

error() { echo "error: $*" >&2; exit 1; }

[[ "$(uname)" == "Darwin" ]] || error "apply_settings.sh is macOS-only"
[[ -f "$CONF" ]] || error "missing $CONF"

# Map a friendly name to "preference-key type".
map_key() {
  case "$1" in
    appearance)            echo "Workspace.appearance string" ;;
    dark_theme)            echo "Workspace.darkThemeID string" ;;
    light_theme)           echo "Workspace.lightThemeID string" ;;
    interface_style)       echo "Workspace.interfaceStyle string" ;;
    pane_glass)            echo "Workspace.usesPaneGlass bool" ;;
    tab_icon_tint)         echo "Workspace.tabIconTintMode string" ;;
    app_icon)              echo "Workspace.appIcon string" ;;
    font_style)            echo "Workspace.terminalFontStyle string" ;;
    font_size)             echo "Workspace.terminalFontPointSize float" ;;
    sidebar_font_size)     echo "Workspace.sidebarTextPointSize float" ;;
    cursor_style)          echo "Workspace.terminalCursorStyle string" ;;
    cursor_blink)          echo "Workspace.terminalCursorBlinkUsesCustomInterval bool" ;;
    cursor_blink_interval) echo "Workspace.terminalCursorBlinkIntervalMilliseconds int" ;;
    cursor_shaders)        echo "Workspace.cursorShadersEnabled bool" ;;
    tab_style)             echo "Workspace.tabStyle string" ;;
    toolbar_behavior)      echo "Workspace.toolbarBehavior string" ;;
    sidebar_position)      echo "Workspace.sidebarPosition string" ;;
    sidebar_collapsed)     echo "Workspace.sidebarCollapsed bool" ;;
    sidebar_activity)      echo "Workspace.sidebarShowsActivity bool" ;;
    pane_density)          echo "Workspace.paneDensity string" ;;
    pane_headers)          echo "Workspace.paneHeaderVisibility string" ;;
    show_pane_headers)     echo "Workspace.showsPaneHeaders bool" ;;
    inactive_pane_fade)    echo "Workspace.inactivePaneFadeMode string" ;;
    standard_inactive_pane_styles) echo "Workspace.usesStandardInactiveWindowPaneStyles bool" ;;
    activity_grouping)     echo "Workspace.activityGrouping string" ;;
    activity_grouping_reset) echo "Workspace.activityGroupingResetToPriority bool" ;;
    *) return 1 ;;
  esac
}

apply_setting() {
  local name="$1" value="$2" mapped pref_key type
  mapped="$(map_key "$name")" || error "unknown setting: $name"
  read -r pref_key type <<< "$mapped"

  case "$type" in
    string)
      defaults write "$DOMAIN" "$pref_key" -string "$value"
      ;;
    bool)
      case "$value" in
        true|false) defaults write "$DOMAIN" "$pref_key" -bool "$value" ;;
        *) error "$name: expected true or false, got '$value'" ;;
      esac
      ;;
    int)
      [[ "$value" =~ ^-?[0-9]+$ ]] || error "$name: expected an integer, got '$value'"
      defaults write "$DOMAIN" "$pref_key" -int "$value"
      ;;
    float)
      [[ "$value" =~ ^-?[0-9]+([.][0-9]+)?$ ]] || error "$name: expected a number, got '$value'"
      defaults write "$DOMAIN" "$pref_key" -float "$value"
      ;;
  esac
  echo "  $name -> $pref_key = $value"
}

count=0
while IFS= read -r raw || [[ -n "$raw" ]]; do
  line="${raw%%#*}"
  line="${line#"${line%%[![:space:]]*}"}"
  line="${line%"${line##*[![:space:]]}"}"
  [[ -z "$line" ]] && continue
  [[ "$line" == *=* ]] || error "expected 'key = value', got: $raw"

  name="${line%%=*}"
  value="${line#*=}"
  name="${name%"${name##*[![:space:]]}"}"
  value="${value#"${value%%[![:space:]]*}"}"
  value="${value%"${value##*[![:space:]]}"}"

  apply_setting "$name" "$value"
  count=$((count + 1))
done < "$CONF"

echo "Applied $count Rex settings. Restart Rex.app for changes to take full effect."
