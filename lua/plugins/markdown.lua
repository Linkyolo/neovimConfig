local vault_path = vim.fn.expand '~' .. '/Documenti/vault'

return {
  { -- Community-maintained fork of obsidian.nvim with native blink.cmp & snacks.picker support
    'obsidian-nvim/obsidian.nvim',
    version = '*',
    cmd = 'Obsidian',
    event = {
      'BufReadPre ' .. vault_path .. '/**.md',
      'BufNewFile ' .. vault_path .. '/**.md',
    },
    dependencies = {
      'nvim-lua/plenary.nvim',
    },
    keys = {
      { '<leader>od', '<cmd>Obsidian today<CR>', desc = '[O]bsidian [D]aily note' },
      { '<leader>on', '<cmd>Obsidian new<CR>', desc = '[O]bsidian [N]ew note (inbox)' },
      { '<leader>ot', '<cmd>Obsidian template<CR>', desc = '[O]bsidian [T]emplate' },
      { '<leader>os', '<cmd>Obsidian search<CR>', desc = '[O]bsidian [S]earch notes' },
      { '<leader>ob', '<cmd>Obsidian backlinks<CR>', desc = '[O]bsidian [B]acklinks' },
      { '<leader>ol', '<cmd>Obsidian link<CR>', mode = { 'n', 'x' }, desc = '[O]bsidian [L]ink' },
      { '<leader>oo', '<cmd>Obsidian follow_link<CR>', desc = '[O]bsidian follow link' },
      { '<leader>op', '<cmd>Obsidian open<CR>', desc = '[O]bsidian o[p]en in app' },
      { 'gd', '<cmd>Obsidian follow_link<CR>', ft = 'markdown', desc = 'Follow wikilink' },
    },
    ---@module 'obsidian'
    ---@type obsidian.config
    opts = {
      legacy_commands = false,
      workspaces = {
        {
          name = 'work',
          path = '~/Documenti/vault',
        },
      },

      -- New notes land in inbox first
      new_notes_location = 'notes_subdir',
      notes_subdir = 'inbox',

      -- Human-readable filenames instead of random IDs
      note_id_func = function(title)
        if title ~= nil then
          return title:gsub(' ', '-'):gsub('[^A-Za-z0-9-]', ''):lower()
        else
          return os.date '%Y%m%d%H%M%S'
        end
      end,

      daily_notes = {
        folder = 'daily',
        date_format = '%Y-%m-%d',
        alias_format = '%B %-d, %Y',
        default_tags = { 'daily' },
        template = 'daily.md',
      },

      templates = {
        folder = 'templates',
        date_format = '%Y-%m-%d',
        time_format = '%H:%M',
      },

      -- Native blink.cmp completion for [[wikilinks]] and #tags
      completion = {
        nvim_cmp = false,
        blink = true,
        min_chars = 2,
      },

      -- Native snacks.picker integration (no fzf-lua needed)
      picker = {
        name = 'snacks.picker',
      },

      follow_url_func = function(url)
        vim.ui.open(url)
      end,

      attachments = {
        img_folder = 'assets',
      },

      -- UI rendering delegated to render-markdown.nvim + render-latex.nvim
      ui = {
        enable = false,
      },
    },
  },

  { -- Markdown visual rendering (inline LaTeX via unicode; display math handled by render-latex.nvim)
    'MeanderingProgrammer/render-markdown.nvim',
    ft = 'markdown',
    dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.nvim' },
    ---@module 'render-markdown'
    ---@type render.md.UserConfig
    opts = {
      latex = {
        enabled = true,
        converter = { 'latex2text', 'utftex' },
        inline = true,
        block = false,
        highlight = 'RenderMarkdownMath',
      },
      -- Keep YAML frontmatter raw/editable in vault notes
      yaml = { enabled = false },
    },
  },

  { -- Display math ($$...$$) LaTeX rendering
    'techwizrd/render-latex.nvim',
    ft = 'markdown',
    opts = {},
  },
}
