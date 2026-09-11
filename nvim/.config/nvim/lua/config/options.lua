-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua

local opt = vim.opt

-- General visual & terminal settings
opt.termguicolors = true
opt.pumblend = 0
opt.winblend = 0
opt.cursorline = true

-- Python tooling selection
vim.g.lazyvim_python_lsp = "pyright"
vim.g.lazyvim_python_ruff = "ruff"

-- Lazygit configuration integration
vim.g.lazygit_config = true
