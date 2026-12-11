-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds here
-- Filetype-specific indentation

-- Map shell scripts to the Bash Treesitter parser
vim.treesitter.language.register("bash", "sh")
