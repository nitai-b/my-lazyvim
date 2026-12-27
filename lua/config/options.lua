-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Vertical guide at column 80
vim.opt.colorcolumn = "80"

-- PHP: use intelephense (runs on Node) instead of phpactor (needs php installed)
vim.g.lazyvim_php_lsp = "intelephense"
