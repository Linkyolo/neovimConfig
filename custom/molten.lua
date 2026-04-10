return {
  {
    'benlubas/molten-nvim',
    version = '^1.0.0',
    dependencies = { '3rd/image.nvim' },
    build = ':UpdateRemotePlugins',
    ft = { 'python' },
    init = function()
      vim.g.molten_image_provider = 'image.nvim'
      vim.g.molten_auto_open_output = true
      vim.g.molten_enter_output_behavior = 'open_and_enter'
      vim.g.molten_output_win_max_height = 999
      vim.g.molten_output_virt_lines = true
      vim.g.molten_output_win_hide_on_leave = false
      vim.g.molten_virt_text_output = false
      vim.g.molten_wrap_output = false
      vim.g.molten_output_show_more = true
      -- removed molten_output_win_style = 'minimal' — conflicts with show_more (needs a border)
      -- explicit border table so border features (show_more, highlights) work correctly
      vim.g.molten_output_win_border = { '', '━', '', '' }
    end,
    config = function()
      local o = { silent = true }
      vim.keymap.set('n', '<leader>mi', ':MoltenInit<CR>', vim.tbl_extend('force', o, { desc = 'Molten Init' }))
      vim.keymap.set('n', '<leader>mr', ':MoltenEvaluateOperator<CR>', vim.tbl_extend('force', o, { desc = 'Run operator' }))
      vim.keymap.set('n', '<leader>ml', ':MoltenEvaluateLine<CR>', vim.tbl_extend('force', o, { desc = 'Run line' }))
      vim.keymap.set('v', '<leader>mr', ':MoltenEvaluateVisual<CR>', vim.tbl_extend('force', o, { desc = 'Run selection' }))
      vim.keymap.set('n', '<leader>md', ':MoltenDelete<CR>', vim.tbl_extend('force', o, { desc = 'Delete cell' }))
      vim.keymap.set('n', '<leader>mo', ':noautocmd MoltenEnterOutput<CR>', vim.tbl_extend('force', o, { desc = 'Show/enter output' }))
      vim.keymap.set('n', '<leader>mh', ':MoltenHideOutput<CR>', vim.tbl_extend('force', o, { desc = 'Hide output' }))

      vim.keymap.set('n', '<leader>mc', function()
        local start = vim.fn.search('^# %%', 'bcnW')
        local finish = vim.fn.search('^# %%', 'nW')
        local s = start == 0 and 1 or start + 1
        local e = finish == 0 and vim.fn.line '$' or finish - 1
        if s > e then
          return
        end
        local keys = vim.api.nvim_replace_termcodes(s .. 'GV' .. e .. 'G:<C-u>MoltenEvaluateVisual<CR>', true, false, true)
        vim.fn.feedkeys(keys, 'n')
      end, { silent = true, desc = 'Run cell' })
    end,
  },
}
