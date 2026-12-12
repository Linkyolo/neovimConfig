-- Core autocommands (Neovim 0.13+)

-- Highlight yanked text using Neovim 0.13's `vim.hl.hl_op()` (replaces deprecated `vim.hl.on_yank()`)
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking text',
  group = vim.api.nvim_create_augroup('config-highlight-yank', { clear = true }),
  callback = function()
    if vim.hl and vim.hl.hl_op then
      vim.hl.hl_op()
    else
      vim.hl.on_yank()
    end
  end,
})
