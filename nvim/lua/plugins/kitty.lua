-- Kitty 终端集成插件

return {
  -- Kitty 回滚缓冲区：用 Neovim 浏览终端历史
  {
    "mikesmithgh/kitty-scrollback.nvim",
    event = "VeryLazy",
    config = function()
      require("kitty-scrollback").setup()
    end,
  },

  -- 统一分屏导航：Kitty 窗口 ↔ Neovim 窗口 无缝切换
  {
    "mrjones2014/smart-splits.nvim",
    event = "VeryLazy",
    config = function()
      -- 用 Ctrl+hjkl 在 Kitty 和 Neovim 分屏间导航
      -- Ctrl+方向键 调整大小
      vim.keymap.set("n", "<C-h>", require("smart-splits").move_cursor_left)
      vim.keymap.set("n", "<C-j>", require("smart-splits").move_cursor_down)
      vim.keymap.set("n", "<C-k>", require("smart-splits").move_cursor_up)
      vim.keymap.set("n", "<C-l>", require("smart-splits").move_cursor_right)
      vim.keymap.set("n", "<C-Left>", require("smart-splits").resize_left)
      vim.keymap.set("n", "<C-Down>", require("smart-splits").resize_down)
      vim.keymap.set("n", "<C-Up>", require("smart-splits").resize_up)
      vim.keymap.set("n", "<C-Right>", require("smart-splits").resize_right)
    end,
  },
}
