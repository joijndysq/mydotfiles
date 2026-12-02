-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- 打开键位手册
vim.keymap.set("n", "<leader>fk", function()
  vim.cmd.edit(vim.fn.fnameescape(vim.fn.stdpath("config") .. "/KEYMAPS.md"))
end, { desc = "打开键位手册" })
