return {
  'folke/trouble.nvim',
  cmd = 'Trouble',
  opts = {},
  vim.keymap.set('n', '<leader>xx', '<cmd>Trouble diagnostics toggle<cr>'),
}
