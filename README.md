# 💜 NVim Theme - Purple/Dark-Blue LazyVim Config

A beautiful LazyVim configuration with a custom purple and dark-blue color scheme using Catppuccin.

## 🎨 Features

- **Custom Purple/Dark-Blue Theme** - Based on Catppuccin Mocha with custom color overrides
- **Transparent Background** - Clean, modern look
- **UI Polish**:
  - Bufferline with fancy tabs
  - Lualine statusline
  - Noice.nvim for clean notifications
  - Which-key for keybinding hints
  - Neo-tree file explorer
  - Indent guides with indent-blankline
- **Essential Plugins**:
  - nvim-autopairs
  - Comment.nvim
  - gitsigns.nvim
  - nvim-surround
  - flash.nvim
  - mini.nvim collection
  - Telescope fuzzy finder
  - Full LSP setup with nvim-cmp

## 📦 Installation

### Option 1: Fresh Install (Recommended)

1. Backup your current config (if any):
```bash
mv ~/.config/nvim ~/.config/nvim.backup
mv ~/.local/share/nvim ~/.local/share/nvim.backup
mv ~/.local/state/nvim ~/.local/state/nvim.backup
```

2. Clone this config:
```bash
git clone <your-repo-url> ~/.config/nvim
```

3. Start Neovim:
```bash
nvim
```

Lazy.nvim will automatically install all plugins on first launch.

### Option 2: Use as Reference

Copy the structure to your existing config:
```
~/.config/nvim/
├── init.lua
├── lua/
│   ├── config/
│   │   ├── options.lua
│   │   ├── keymaps.lua
│   │   ├── autocmds.lua
│   │   └── theme.lua
│   └── plugins/
│       ├── theme.lua
│       ├── ui.lua
│       └── extras.lua
```

## ⌨️ Key Bindings

### Leader Key (Space)

| Key | Action |
|-----|--------|
| `<leader>b` | Buffer operations |
| `<leader>f` | File find (Telescope) |
| `<leader>g` | Git operations |
| `<leader>s` | Search |
| `<leader>t` | Tools |
| `<leader>u` | UI toggles |
| `<leader>w` | Window management |
| `<leader>x` | Diagnostics |

### General

| Key | Action |
|-----|--------|
| `jk` / `kj` | Exit insert mode |
| `<C-h/j/k/l>` | Navigate splits |
| `<C-Up/Down/Left/Right>` | Resize windows |
| `[d` / `]d` | Navigate diagnostics |
| `<leader>nh` | Clear search highlight |

## 🎨 Customization

### Changing Colors

Edit `lua/plugins/theme.lua` - modify the `color_overrides` section:

```lua
color_overrides = {
  mocha = {
    base = "#0a0a14",      -- Main background
    mauve = "#cba6f7",     -- Primary purple
    blue = "#89b4fa",      -- Primary blue
    -- ... more colors
  },
}
```

### Adding Plugins

Create a new file in `lua/plugins/` or add to existing plugin files:

```lua
return {
  "author/plugin-name",
  opts = { ... },
}
```

## 🔧 Requirements

- Neovim 0.9.0+
- A Nerd Font (for icons)
- Git
- A terminal with true color support

## 📝 Notes

- The theme uses a transparent background by default
- Cursorline is only shown in the active window
- Auto-pairs, comments, and surrounds are enabled
- LSP is pre-configured for Lua (add more in `lua/plugins/extras.lua`)

## 🐛 Troubleshooting

### Colors look wrong
Make sure your terminal supports true colors and you're using a Nerd Font.

### Plugins not loading
Run `:Lazy sync` to force plugin installation.

### Icons not showing
Install a Nerd Font and set it in your terminal settings.

## 💜 Color Palette

| Name | Hex | Preview |
|------|-----|---------|
| Base | `#0a0a14` | █ |
| Mauve | `#cba6f7` | █ |
| Purple | `#9d7cd8` | █ |
| Deep Purple | `#7264a8` | █ |
| Dark Blue | `#5d6b99` | █ |
| Nebula | `#8b89d6` | █ |
| Blue | `#89b4fa` | █ |
| Lavender | `#b4befe` | █ |

---

Made with 💜 by Alice
