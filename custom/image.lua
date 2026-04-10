return {
  '3rd/image.nvim',
  lazy = false,
  priority = 1001,
  config = function()
    require('image').setup {
      backend = 'kitty',
      integrations = {},
      max_width = 150,
      max_height = 40,
      max_height_window_percentage = math.huge,
      max_width_window_percentage = math.huge,
      window_overlap_clear_enabled = true,
      window_overlap_clear_ft_ignore = { 'cmp_menu', 'cmp_docs', '' },
      tmux_show_only_in_active_window = true,
    }
  end,
}
