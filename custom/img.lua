return {
  '3rd/image.nvim',
  lazy = false, -- deve caricarsi prima di molten
  opts = {
    backend = 'kitty',
    integrations = {},
    max_width = 100,
    max_height = 40, -- era 12, aumentalo
    max_width_window_percentage = 60,
    max_height_window_percentage = 80,
  },
}
