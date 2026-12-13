# ❄️ Dotfiles

A modern, minimal, keyboard-driven dotfiles ecosystem unified under the **Catppuccin Mocha** palette. Built for speed, aesthetic harmony, and seamless muscle memory across **Ubuntu (Hyprland)** and **macOS (AeroSpace)**.

---

## 🛠️ Tooling Stack

| Category | Ubuntu / Linux | macOS | Config Location |
| :--- | :--- | :--- | :--- |
| **Window Manager** | **Hyprland** (v0.57.2, Lua engine) | **AeroSpace** (v2, Tiling WM) | [`hypr/`](file:///home/kaizen/dotfiles/hypr/.config/hypr/hyprland.lua), [`aerospace/`](file:///home/kaizen/dotfiles/aerospace/.config/aerospace/aerospace.toml) |
| **Desktop Shell** | **Wayle** (v0.7.1, GTK4/Rust) | macOS native menubar | [`wayle/`](file:///home/kaizen/dotfiles/wayle/.config/wayle/config.toml) |
| **Launcher & Clipboard** | **Vicinae** | **Raycast** | [`vicinae/`](file:///home/kaizen/dotfiles/vicinae/.config/vicinae/settings.json) |
| **Terminal** | **Kitty** | **Kitty** | [`kitty/`](file:///home/kaizen/dotfiles/kitty/.config/kitty/theme.conf) |
| **Shell & Prompt** | **Zsh** + **Oh-My-Posh** | **Zsh** + **Oh-My-Posh** | [`zsh/`](file:///home/kaizen/dotfiles/zsh/.config/zsh/zshrc), [`oh-my-posh/`](file:///home/kaizen/dotfiles/oh-my-posh/.config/oh-my-posh/zen.toml) |
| **History Sync** | **Atuin** | **Atuin** | [`atuin/`](file:///home/kaizen/dotfiles/atuin/.config/atuin/config.toml) |
| **Code Editors** | **Neovim** & **Zed** | **Neovim** & **Zed** | [`nvim/`](file:///home/kaizen/dotfiles/nvim/.config/nvim/lua/custom/plugins/colorscheme.lua), [`zed/`](file:///home/kaizen/dotfiles/zed/.config/zed/settings.json) |
| **Web Browsers** | **Zen Browser** & **Firefox** | **Zen Browser** & **Firefox** | [`zen/`](file:///home/kaizen/dotfiles/zen/setup_zen.sh), [`firefox/`](file:///home/kaizen/dotfiles/firefox/setup_firefox.sh) |
| **Multiplexer** | **Tmux** (Catppuccin + `wl-copy`) | **Tmux** (Catppuccin) | [`tmux/`](file:///home/kaizen/dotfiles/tmux/.config/tmux/tmux.conf) |
| **System Monitor** | **btop** (Catppuccin Mocha) | **btop** (Catppuccin Mocha) | [`btop/`](file:///home/kaizen/dotfiles/btop/.config/btop/btop.conf) |
| **Git Interface** | **Lazygit** & CLI | **Lazygit** & CLI | [`lazygit/`](file:///home/kaizen/dotfiles/lazygit/.config/lazygit/config.yml) |
| **AI Agent CLI** | **OpenCode** (V2, Catppuccin Mocha) | **OpenCode** | [`opencode/`](file:///home/kaizen/dotfiles/opencode/.config/opencode/opencode.json) |
| **Runtime Manager**| **Mise** (Node, Python, Go, Rust, tools) | **Mise** | [`mise/`](file:///home/kaizen/dotfiles/mise/.config/mise/config.toml) |

---

## ⌨️ Unified Keybindings (Muscle Memory Across Platforms)

Both **Hyprland** (Linux) and **AeroSpace** (macOS) share identical ergonomics:
* On Linux: <kbd>Super</kbd> (Windows key) is the modifier.
* On macOS: <kbd>Alt</kbd> (Option key) is the modifier.
* Workspaces **1-10** are shared across both environments; macOS (AeroSpace) adds extra letter workspaces.

| Action | Linux (Hyprland) | macOS (AeroSpace) |
| :--- | :--- | :--- |
| **Terminal (Kitty)** | <kbd>Super</kbd> + <kbd>T</kbd> or <kbd>Return</kbd> | <kbd>Alt</kbd> + <kbd>T</kbd> or <kbd>Return</kbd> |
| **Browser (Zen / Firefox)** | Open via Vicinae (<kbd>Super</kbd> + <kbd>Space</kbd>) | Open via Raycast (<kbd>Alt</kbd> + <kbd>Space</kbd>) |
| **Launcher / Search** | <kbd>Super</kbd> + <kbd>Space</kbd> (Vicinae) | <kbd>Alt</kbd> + <kbd>Space</kbd> (Raycast) |
| **Clipboard History** | <kbd>Super</kbd> + <kbd>V</kbd> (Vicinae) | <kbd>Alt</kbd> + <kbd>V</kbd> (Raycast) |
| **Emoji Picker** | <kbd>Super</kbd> + <kbd>.</kbd> (Vicinae) | <kbd>Alt</kbd> + <kbd>.</kbd> (Raycast) |
| **Terminal Editor (Neovim)** | <kbd>Super</kbd> + <kbd>C</kbd> | <kbd>Alt</kbd> + <kbd>C</kbd> |
| **GUI Editor (Zed)** | <kbd>Super</kbd> + <kbd>Z</kbd> | <kbd>Alt</kbd> + <kbd>Z</kbd> |
| **AI Agent (OpenCode)** | <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>C</kbd> | <kbd>Alt</kbd> + <kbd>Shift</kbd> + <kbd>C</kbd> |
| **Cycle Windows** | <kbd>Alt</kbd> + <kbd>Tab</kbd> (Native cycling) | <kbd>Alt</kbd> + <kbd>Tab</kbd> (Native cycling) |
| **Prev / Next Workspace** | <kbd>Super</kbd> + <kbd>H</kbd> / <kbd>L</kbd> | <kbd>Alt</kbd> + <kbd>H</kbd> / <kbd>L</kbd> |
| **Focus Window (Vim)** | <kbd>Super</kbd> + <kbd>J</kbd> / <kbd>K</kbd> | <kbd>Alt</kbd> + <kbd>J</kbd> / <kbd>K</kbd> |
| **Move Window to Prev / Next WS & Follow** | <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>H</kbd> / <kbd>L</kbd> | <kbd>Alt</kbd> + <kbd>Shift</kbd> + <kbd>H</kbd> / <kbd>L</kbd> |
| **Move Window (Vim)** | <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>J</kbd> / <kbd>K</kbd> | <kbd>Alt</kbd> + <kbd>Shift</kbd> + <kbd>J</kbd> / <kbd>K</kbd> |
| **Switch Workspace 1-10** | <kbd>Super</kbd> + <kbd>1</kbd> .. <kbd>0</kbd> | <kbd>Alt</kbd> + <kbd>1</kbd> .. <kbd>0</kbd> |
| **Move Window to WS 1-10**| <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>1</kbd> .. <kbd>0</kbd> | <kbd>Alt</kbd> + <kbd>Shift</kbd> + <kbd>1</kbd> .. <kbd>0</kbd> |
| **Switch Letter WS (A,D,E,G,I,M,N,O,P,S,U,W,X,Y)** | N/A | <kbd>Alt</kbd> + <kbd>letter</kbd> |
| **Move Window to Letter WS & Follow** | N/A | <kbd>Alt</kbd> + <kbd>Shift</kbd> + <kbd>letter</kbd> |
| **Close Window** | <kbd>Super</kbd> + <kbd>Q</kbd> | <kbd>Alt</kbd> + <kbd>Q</kbd> |
| **Toggle Fullscreen** | <kbd>Super</kbd> + <kbd>F</kbd> | <kbd>Alt</kbd> + <kbd>F</kbd> |
| **Toggle Float / Tile** | <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>Space</kbd> | <kbd>Alt</kbd> + <kbd>Shift</kbd> + <kbd>Space</kbd> |
| **Toggle Topbar (Wayle)** | <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>B</kbd> | N/A (macOS native menubar) |
| **Reload Config** | <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>R</kbd> | <kbd>Alt</kbd> + <kbd>Shift</kbd> + <kbd>R</kbd> |

---

## 🚀 Installation & Setup

### 🐧 Ubuntu / Linux (Hyprland Desktop)
To bootstrap the complete desktop environment (Hyprland, Wayle, Vicinae, Kitty, fonts, mise tools, wallpapers, and browser profiles):

```bash
git clone --recurse-submodules https://github.com/your-username/dotfiles.git ~/dotfiles
cd ~/dotfiles
./hypr_install.sh
```

Or for base CLI tools and configs only:
```bash
./install.sh
```

### 🍎 macOS (AeroSpace Desktop)
To bootstrap Homebrew, AeroSpace, Kitty, Raycast, Neovim, Zed, mise, and stowed configs:

```bash
git clone --recurse-submodules https://github.com/your-username/dotfiles.git ~/dotfiles
cd ~/dotfiles
./mac_install.sh
```

---

## 🤖 OpenCode (AI Agent CLI)

OpenCode is installed through **mise** and stowed from [`opencode/`](file:///home/kaizen/dotfiles/opencode/.config/opencode/opencode.json). The same configuration is shared across Linux and macOS:

```
opencode/.config/opencode/
├── opencode.json         # zsh shell, default model, permissions, formatter
├── cli.json              # Catppuccin Mocha theme, cursor, layout, keybinds
├── AGENTS.md             # Global engineering guidelines
├── agents/               # reviewer, query, and critical-dev agents
├── commands/             # /review and /commit
└── skills/balamurugan-100/ # pinned skills submodule
```

Skills are loaded from the [`Balamurugan-100/skills`](https://github.com/Balamurugan-100/skills) GitHub repo as a pinned Git submodule. Update it from the dotfiles root with `git submodule update --remote --merge opencode/.config/opencode/skills/balamurugan-100`, then commit the updated submodule pointer.

The default model is `openai/gpt-6-luna`. Authenticate the provider before using it, then update `model` in `opencode.json` to switch models.

Launch it with <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>C</kbd> on Linux or <kbd>Alt</kbd> + <kbd>Shift</kbd> + <kbd>C</kbd> on macOS, or run the `oc` shell alias (auto-approve mode).

---

## 🌐 Reproducible Browser Profiles (Zen & Firefox)

Both **Zen Browser** and **Firefox** profiles are declarative and reproducible across machines:

```
zen/
├── setup_zen.sh          # Auto-links profile configuration
├── user.js               # Hardware accel (VAAPI), smooth scroll, privacy, tabs on right
├── vimium-options.json   # Vimium / Vimium C keymaps & Catppuccin Mocha theme
└── chrome/
    ├── userChrome.css    # Catppuccin Mocha UI for Zen Browser (right-side tabs)
    └── userContent.css   # Catppuccin Mocha for internal / newtab pages

firefox/
├── setup_firefox.sh      # Auto-links profile configuration
├── user.js               # Native vertical tabs on right side, privacy & performance
├── vimium-options.json   # Vimium / Vimium C keymaps & Catppuccin Mocha theme
└── chrome/
    ├── userChrome.css    # Zen UI (floating container, right-side vertical tabs)
    └── userContent.css   # Catppuccin Mocha for internal pages
```

### ⌨️ Vimium Keybindings (Copy URL & Markdown)
Both browsers support reproducible Vimium / Vimium C configurations stored in `vimium-options.json`:
* <kbd>y</kbd><kbd>m</kbd> or <kbd>Ctrl</kbd> + <kbd>Shift</kbd> + <kbd>M</kbd> $\rightarrow$ **Copy URL as Markdown** (`[Page Title](URL)`)
* <kbd>Ctrl</kbd> + <kbd>Shift</kbd> + <kbd>C</kbd> or <kbd>y</kbd><kbd>y</kbd> $\rightarrow$ Copy Plain URL
* <kbd>J</kbd> / <kbd>K</kbd> (or <kbd>gT</kbd> / <kbd>gt</kbd>) $\rightarrow$ Previous / Next Tab (tabs on right)
* <kbd>x</kbd> / <kbd>X</kbd> $\rightarrow$ Close Tab / Restore Closed Tab
* <kbd>t</kbd> $\rightarrow$ Create New Tab
* <kbd>f</kbd> / <kbd>F</kbd> $\rightarrow$ Open Link Hint (Current / New Tab)
* <kbd>j</kbd> / <kbd>k</kbd> / <kbd>d</kbd> / <kbd>u</kbd> $\rightarrow$ Smooth scrolling (Vim keys)

*(To import: Open Vimium C Options $\rightarrow$ Show Advanced Options $\rightarrow$ Restore from Backup / paste `vimium-options.json`)*.

#### 📌 Native Bookmarklet Alternative (Zero Extensions)
You can also create a bookmark in Firefox / Zen named `Copy Markdown` with keyword `md` and location:
```javascript
javascript:navigator.clipboard.writeText(`[${document.title}](${window.location.href})`);void(0);
```
Pressing <kbd>Ctrl</kbd> + <kbd>L</kbd> $\rightarrow$ typing `md` $\rightarrow$ <kbd>Enter</kbd> copies `[Title](URL)` directly to clipboard!
```

Run either script anytime to apply the configuration to any local profile (Linux Flatpak, native Linux, or macOS):
```bash
~/dotfiles/zen/setup_zen.sh
~/dotfiles/firefox/setup_firefox.sh
```

---

## 📦 Directory Structure

```
dotfiles/
├── aerospace/            # AeroSpace window manager config for macOS
├── atuin/                # Shell history sync & search
├── btop/                 # System monitor with Catppuccin Mocha theme
├── firefox/              # Reproducible Firefox profile & userChrome.css
├── git/                  # Global gitconfig and gitignore
├── hypr/                 # Hyprland (hyprland.lua, hyprpaper, hypridle, hyprlock)
├── kitty/                # Kitty terminal with Catppuccin Mocha
├── lazygit/              # TUI git client with Catppuccin Mocha theme
├── mise/                 # Polyglot runtimes & CLI tools config
├── nvim/                 # Neovim (Lazy.nvim, transparent Catppuccin Mocha)
├── oh-my-posh/           # NEON//SHINOBI prompt theme (zen.toml)
├── opencode/             # AI agent CLI configuration
├── tmux/                 # Tmux with Catppuccin & Wayland clipboard
├── vicinae/              # Raycast-style launcher, clipboard, and emoji selector
├── wayle/                # Minimal 27px GTK4/Rust desktop menubar
├── zed/                  # Zed editor settings & Catppuccin Mocha theme
├── zen/                  # Reproducible Zen browser profile & userChrome.css
├── zsh/                  # Modular Zsh configuration
├── install.sh            # Universal bootstrap script
├── hypr_install.sh       # Ubuntu / Hyprland full installer
└── mac_install.sh        # macOS / AeroSpace full installer
```
