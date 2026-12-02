-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.g.ai_cmp = true -- Codeium 集成到 blink.cmp 补全菜单

vim.opt.relativenumber = true -- 相对行号，方便跳转
vim.opt.scrolloff = 8 -- 光标上下始终保持 8 行可见
vim.opt.wrap = false -- 代码场景默认不折行
