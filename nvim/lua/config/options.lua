-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
--
-- ~/.config/nvim/lua/config/options.lua

-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
local opt = vim.opt

-- Set indentation to 4 spaces
opt.tabstop = 4 -- A TAB character looks like 4 spaces
opt.shiftwidth = 4 -- Number of spaces inserted when indenting (e.g., with >>)
opt.softtabstop = 4 -- Number of spaces inserted/removed when pressing TAB/backspace
opt.expandtab = true -- Pressing the TAB key will insert spaces instead of a TAB character

-- Other general settings you might want
opt.autoindent = true -- Copy indent from current line when starting a new line
