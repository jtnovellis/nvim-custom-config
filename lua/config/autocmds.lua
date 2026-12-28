-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- tiny-glimmer animates yanks; drop LazyVim's highlight so they don't play twice
pcall(vim.api.nvim_del_augroup_by_name, "lazyvim_highlight_yank")

-- Mode-colored cursor, cursorline and smear trail
require("config.mode_colors").setup()

-- Daily update of plugins, Mason tools and treesitter parsers
require("config.autoupdate").setup()
