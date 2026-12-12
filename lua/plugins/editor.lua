return {
  { -- Detect tabstop and shiftwidth automatically (pure Lua replacement for vim-sleuth)
    'NMAC427/guess-indent.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    opts = {},
  },

  { -- Collection of small independent plugins/modules
    'nvim-mini/mini.nvim',
    config = function()
      -- Better Around/Inside textobjects.
      -- Remap `around_next`/`inside_next` away from `an`/`in` to avoid colliding with
      -- Neovim >= 0.12's built-in incremental selection (`:help treesitter-incremental-selection`).
      require('mini.ai').setup {
        mappings = {
          around_next = 'aa',
          inside_next = 'ii',
        },
        n_lines = 500,
      }

      require('mini.surround').setup()

      -- Single icon provider across the entire config (mocks nvim-web-devicons transparently)
      require('mini.icons').setup()
      MiniIcons.mock_nvim_web_devicons()

      local statusline = require 'mini.statusline'
      statusline.setup { use_icons = vim.g.have_nerd_font }
      ---@diagnostic disable-next-line: duplicate-set-field
      statusline.section_location = function()
        return '%2l:%-2v'
      end
    end,
  },

  { -- Auto-close brackets and quotes
    'windwp/nvim-autopairs',
    event = 'InsertEnter',
    opts = {},
  },

  { -- Pending keybind popup
    'folke/which-key.nvim',
    event = 'VimEnter',
    ---@module 'which-key'
    ---@type wk.Opts
    opts = {
      delay = 0,
      icons = {
        mappings = vim.g.have_nerd_font,
      },
      spec = {
        { '<leader>a', group = '[A]I (Sidekick)', mode = { 'n', 'x' } },
        { '<leader>c', group = '[C]ode', mode = { 'n', 'x' } },
        { '<leader>d', group = '[D]ocument' },
        { '<leader>g', group = '[G]it' },
        { '<leader>h', group = 'Git [H]unk', mode = { 'n', 'v' } },
        { '<leader>m', group = '[M]olten', mode = { 'n', 'v' } },
        { '<leader>o', group = '[O]bsidian' },
        { '<leader>r', group = '[R]ename' },
        { '<leader>s', group = '[S]earch', mode = { 'n', 'x' } },
        { '<leader>t', group = '[T]oggle' },
        { '<leader>w', group = '[W]orkspace' },
        { '<leader>x', group = 'Trouble / Diagnostics' },
        { 'gr', group = 'LSP Actions', mode = { 'n' } },
      },
    },
  },

  { -- Fast cursor jumps
    'folke/flash.nvim',
    event = 'VeryLazy',
    opts = {
      highlight = {
        groups = {
          label = 'FlashLabel',
        },
      },
    },
    keys = {
      {
        's',
        mode = { 'n', 'x', 'o' },
        function()
          require('flash').jump()
        end,
        desc = 'Flash Jump',
      },
    },
    config = function(_, opts)
      require('flash').setup(opts)
      local set_flash_hl = function()
        -- Catppuccin Peach on Surface0
        vim.api.nvim_set_hl(0, 'FlashLabel', { fg = '#fab387', bg = '#313244', bold = true })
      end
      set_flash_hl()
      vim.api.nvim_create_autocmd('ColorScheme', {
        group = vim.api.nvim_create_augroup('config-flash-hl', { clear = true }),
        callback = set_flash_hl,
      })
    end,
  },

  { -- Buffer-like filesystem editor (kept non-lazy so directory buffers hijack cleanly)
    'stevearc/oil.nvim',
    lazy = false,
    ---@module 'oil'
    ---@type oil.SetupOpts
    opts = {
      default_file_explorer = true,
    },
    keys = {
      { '-', '<cmd>Oil<CR>', desc = 'Open parent directory (Oil)' },
      {
        '<leader>.',
        function()
          require('oil').toggle_hidden()
        end,
        desc = 'Toggle hidden files in Oil',
      },
    },
  },

  { -- Fast file bookmarking (uppercase <leader>A / <leader>H avoid colliding with AI <leader>a* & Git <leader>h*)
    'ThePrimeagen/harpoon',
    branch = 'harpoon2',
    dependencies = { 'nvim-lua/plenary.nvim' },
    keys = {
      {
        '<leader>A',
        function()
          require('harpoon'):list():add()
        end,
        desc = 'Harpoon [A]dd file',
      },
      {
        '<leader>H',
        function()
          local harpoon = require 'harpoon'
          harpoon.ui:toggle_quick_menu(harpoon:list())
        end,
        desc = '[H]arpoon menu',
      },
      {
        '<leader>1',
        function()
          require('harpoon'):list():select(1)
        end,
        desc = 'Harpoon file 1',
      },
      {
        '<leader>2',
        function()
          require('harpoon'):list():select(2)
        end,
        desc = 'Harpoon file 2',
      },
      {
        '<leader>3',
        function()
          require('harpoon'):list():select(3)
        end,
        desc = 'Harpoon file 3',
      },
      {
        '<leader>4',
        function()
          require('harpoon'):list():select(4)
        end,
        desc = 'Harpoon file 4',
      },
      {
        '<leader>n',
        function()
          require('harpoon'):list():next()
        end,
        desc = 'Harpoon [n]ext file',
      },
      {
        '<leader>p',
        function()
          require('harpoon'):list():prev()
        end,
        desc = 'Harpoon [p]revious file',
      },
    },
    opts = {},
  },

  { -- Diagnostics, quickfix & symbol list panel
    'folke/trouble.nvim',
    cmd = 'Trouble',
    opts = {},
    keys = {
      { '<leader>xx', '<cmd>Trouble diagnostics toggle<cr>', desc = 'Trouble diagnostics' },
      { '<leader>xX', '<cmd>Trouble diagnostics toggle filter.buf=0<cr>', desc = 'Trouble buffer diagnostics' },
      { '<leader>xq', '<cmd>Trouble qflist toggle<cr>', desc = 'Trouble quickfix list' },
    },
  },

  { -- Highlight TODO, NOTE, FIXME, etc. in comments
    'folke/todo-comments.nvim',
    event = 'VimEnter',
    dependencies = { 'nvim-lua/plenary.nvim' },
    opts = { signs = false },
  },
}
