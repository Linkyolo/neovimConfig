return {
  'akinsho/toggleterm.nvim',
  config = function()
    require('toggleterm').setup {
      size = 15,
      open_mapping = [[<C-\>]], -- toggle with Ctrl+\
      direction = 'horizontal', -- or "float"
      shade_terminals = true,
    }
  end,
}
