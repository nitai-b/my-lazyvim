-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Ctrl+N: open/toggle the file explorer side panel (same as <leader>e, root dir)
vim.keymap.set("n", "<C-n>", function()
  Snacks.explorer({ cwd = LazyVim.root() })
end, { desc = "Toggle Explorer (root dir)" })
