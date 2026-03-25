-- General options
local opt = vim.opt

-- Line numbers
opt.relativenumber = true
opt.number = true
opt.showtabline = 2

-- Tabs & Indentation
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.autoindent = true

-- Line wrapping
opt.wrap = false
opt.scrolloff = 8

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true

-- Appearance
opt.termguicolors = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.splitright = true
opt.splitbelow = true

-- Clipboard
opt.clipboard = "unnamedplus"

-- Backspace
opt.backspace = "indent,eol,start"

-- Undo
opt.undofile = true

-- Update time (faster highlighting)
opt.updatetime = 200

-- Leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- LazyVim options
vim.g.lazyvim_picker = "fzf"
vim.g.lazyvim_python_ide = true
vim.g.lazyvim_rust_lsp = "rust-analyzer"
vim.g.lazyvim_colorscheme = "catppuccin"
