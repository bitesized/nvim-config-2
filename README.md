# nvim config

Personal Neovim configuration using [lazy.nvim](https://github.com/folke/lazy.nvim) as the plugin manager.

## Requirements

- Neovim >= 0.9
- Git (for lazy.nvim and plugin installs)
- A [Nerd Font](https://www.nerdfonts.com/) set in your terminal (for statusline icons)
- `gcc` or `clang` (for Treesitter parser compilation)
- [ripgrep](https://github.com/BurntSushi/ripgrep) (for Telescope grep — `<leader>ps` and `<leader>s` do nothing without it)
- A clipboard provider, **Linux only** (`clipboard = "unnamedplus"` needs one to reach the system clipboard)

## Install

### 1. Install Neovim

**macOS**
```bash
brew install neovim
```

**Ubuntu / Debian**
```bash
sudo apt install neovim
```
> For the latest version, use the [official releases](https://github.com/neovim/neovim/releases) or `snap install nvim --classic`.

**Arch**
```bash
sudo pacman -S neovim
```

### 2. Install dependencies

**macOS**
```bash
brew install ripgrep
```
> Clipboard works out of the box via `pbcopy`/`pbpaste`. Xcode command line tools (`xcode-select --install`) provide `clang` for Treesitter.

**Ubuntu / Debian**
```bash
sudo apt install ripgrep build-essential xclip
```
> Use `wl-clipboard` instead of `xclip` on Wayland.

**Arch**
```bash
sudo pacman -S ripgrep base-devel xclip
```
> Use `wl-clipboard` instead of `xclip` on Wayland.

### 3. Clone this config

```bash
git clone <your-repo-url> ~/.config/nvim
```

### 4. Launch Neovim

```bash
nvim
```

On first launch, lazy.nvim will bootstrap itself and install all plugins automatically. You'll see a progress window. Once complete, restart Neovim.

Mason will then auto-install the configured LSP servers (`rust_analyzer`, `clangd`, `lua_ls`) in the background on startup. You can check progress with `:Mason`.

---

## Plugins

| Plugin | Purpose |
|---|---|
| [lazy.nvim](https://github.com/folke/lazy.nvim) | Plugin manager |
| [gruvbox.nvim](https://github.com/ellisonleao/gruvbox.nvim) | Colorscheme (dark, transparent bg) |
| [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) | Statusline |
| [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) | Fuzzy finder |
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) | Syntax highlighting |
| [harpoon](https://github.com/ThePrimeagen/harpoon/tree/harpoon2) | File bookmarks and quick nav |
| [vim-fugitive](https://github.com/tpope/vim-fugitive) | Git integration |
| [undotree](https://github.com/mbbill/undotree) | Undo history visualizer |
| [mason.nvim](https://github.com/williamboman/mason.nvim) | LSP server installer |
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) | LSP configuration |
| [nvim-cmp](https://github.com/hrsh7th/nvim-cmp) | Completion engine |
| [LuaSnip](https://github.com/L3MON4D3/LuaSnip) | Snippet engine |
| [nvim-autopairs](https://github.com/windwp/nvim-autopairs) | Auto-close brackets/quotes |

---

## Keymaps

Leader key: `<Space>`

### General

| Key | Action |
|---|---|
| `<leader>pv` | Open NetRW (file explorer) |
| `<leader>s` | Replace word under cursor (project-wide) |
| `<leader>p` (visual) | Paste without overwriting register |
| `J` / `K` (visual) | Move selection down / up |

### Telescope

| Key | Action |
|---|---|
| `<leader>pf` | Find files |
| `<C-p>` | Find git-tracked files |
| `<leader>ps` | Grep string (prompted) |

### Harpoon

| Key | Action |
|---|---|
| `<leader>ha` | Add file to harpoon list |
| `<C-e>` | Toggle harpoon menu |
| `<leader>hc` | Clear harpoon list |
| `<C-h/j/k/l>` | Jump to harpoon file 1/2/3/4 |

### Git (Fugitive)

| Key | Action |
|---|---|
| `<leader>gs` | Open Git status |

### Undotree

| Key | Action |
|---|---|
| `<leader>u` | Toggle undotree panel |

### LSP (active when a language server attaches)

| Key | Action |
|---|---|
| `gd` | Go to definition |
| `K` | Hover documentation |
| `<leader>vca` | Code action |
| `<leader>vrn` | Rename symbol |
| `<leader>vrr` | References |
| `<leader>vd` | Show diagnostics (float) |
| `<leader>vws` | Workspace symbol search |
| `[d` / `]d` | Next / prev diagnostic |
| `<C-h>` (insert) | Signature help |

### Completion (nvim-cmp)

| Key | Action |
|---|---|
| `<C-n>` / `<C-p>` | Next / prev suggestion |
| `<C-y>` | Confirm selection |
| `<C-Space>` | Trigger completion |

---

## Structure

```
~/.config/nvim/
├── init.lua                  # Entry point
└── lua/kiran/
    ├── init.lua              # Loads set, keymaps, lazy
    ├── set.lua               # Vim options
    ├── keymaps.lua           # All keymaps (single source of truth)
    ├── lazy.lua              # lazy.nvim bootstrap
    └── plugins/
        ├── autopairs.lua
        ├── colorscheme.lua
        ├── completion.lua
        ├── fugitive.lua
        ├── harpoon.lua
        ├── lsp.lua
        ├── lualine.lua
        ├── telescope.lua
        ├── treesitter.lua
        └── undotree.lua
```
