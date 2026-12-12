return {
  { -- AI CLI companion (folke/sidekick.nvim) supporting Antigravity (`agy`) & Gemini CLI (`gemini`)
    'folke/sidekick.nvim',
    dependencies = {
      'folke/snacks.nvim',
    },
    ---@module 'sidekick'
    ---@type sidekick.Config
    opts = {
      -- Disable Copilot LSP Next Edit Suggestions (not needed for CLI-only workflow)
      nes = {
        enabled = false,
      },
      cli = {
        -- Persist AI CLI sessions in tmux automatically when running inside tmux
        mux = {
          enabled = vim.env.TMUX ~= nil,
          backend = 'tmux',
        },
        tools = {
          agy = {
            cmd = { 'agy' },
          },
          gemini = {
            cmd = { 'gemini' },
          },
        },
      },
    },
    keys = {
      {
        '<leader>aa',
        function()
          require('sidekick.cli').toggle { name = 'agy', focus = true }
        end,
        desc = '[A]I: Toggle [A]ntigravity (agy)',
      },
      {
        '<leader>ag',
        function()
          require('sidekick.cli').toggle { name = 'gemini', focus = true }
        end,
        desc = '[A]I: Toggle [G]emini CLI',
      },
      {
        '<leader>as',
        function()
          require('sidekick.cli').select { filter = { installed = true } }
        end,
        desc = '[A]I: [S]elect installed CLI',
      },
      {
        '<leader>ap',
        function()
          require('sidekick.cli').prompt()
        end,
        mode = { 'n', 'x' },
        desc = '[A]I: Select [P]rompt',
      },
      {
        '<leader>at',
        function()
          require('sidekick.cli').send { msg = '{this}' }
        end,
        mode = { 'n', 'x' },
        desc = '[A]I: Send {[T]his}',
      },
      {
        '<leader>af',
        function()
          require('sidekick.cli').send { msg = '{file}' }
        end,
        desc = '[A]I: Send {[F]ile}',
      },
      {
        '<leader>av',
        function()
          require('sidekick.cli').send { msg = '{selection}' }
        end,
        mode = { 'x' },
        desc = '[A]I: Send [V]isual selection',
      },
      {
        '<leader>ad',
        function()
          require('sidekick.cli').close()
        end,
        desc = '[A]I: [D]etach / close CLI',
      },
    },
  },
}
