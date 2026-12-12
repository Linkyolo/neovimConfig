return {
  { -- Discover & activate Python virtualenvs (venv, poetry, pipenv, conda, pyenv, uv, ...)
    'linux-cultist/venv-selector.nvim',
    ft = 'python',
    keys = {
      { '<leader>cv', '<cmd>VenvSelect<cr>', desc = '[C]ode: Select [V]env' },
    },
    opts = {
      options = {
        picker = 'snacks',
      },
    },
  },

  { -- Interactive Jupyter kernel execution inside Neovim
    -- Tip (Neovim 0.12+): `uv tool install pynvim` sets up the Python provider globally
    -- without polluting project virtualenvs.
    'benlubas/molten-nvim',
    version = '^1.0.0',
    build = ':UpdateRemotePlugins',
    dependencies = {
      { '3rd/image.nvim', opts = {} },
    },
    init = function()
      vim.g.molten_image_provider = 'image.nvim'
      vim.g.molten_output_win_max_height = 25
      vim.g.molten_auto_open_output = false
      vim.g.molten_wrap_output = true
      vim.g.molten_virt_text_output = true
      vim.g.molten_virt_lines_off_by_1 = true
    end,
    config = function()
      local map = vim.keymap.set
      local opts = { silent = true }

      map('n', '<leader>mi', ':MoltenInit<CR>', vim.tbl_extend('force', opts, { desc = '[M]olten [I]nit kernel' }))
      map('n', '<leader>me', ':MoltenEvaluateOperator<CR>', vim.tbl_extend('force', opts, { desc = '[M]olten [E]valuate operator' }))
      map('n', '<leader>ml', ':MoltenEvaluateLine<CR>', vim.tbl_extend('force', opts, { desc = '[M]olten [E]val [L]ine' }))
      map('n', '<leader>mc', ':MoltenReevaluateCell<CR>', vim.tbl_extend('force', opts, { desc = 'Molten [R]eeval [C]ell' }))
      map('v', '<leader>mv', ':<C-u>MoltenEvaluateVisual<CR>gv', vim.tbl_extend('force', opts, { desc = '[M]olten [V]isual eval' }))
      map('n', '<leader>mo', ':MoltenShowOutput<CR>', vim.tbl_extend('force', opts, { desc = '[M]olten [O]utput show' }))
      map('n', '<leader>mh', ':MoltenHideOutput<CR>', vim.tbl_extend('force', opts, { desc = '[M]olten [O]utput hide' }))
      map('n', '<leader>mx', ':MoltenInterrupt<CR>', vim.tbl_extend('force', opts, { desc = '[M]olten Interr[X]upt' }))
      map('n', '<leader>mr', ':MoltenRestart!<CR>', vim.tbl_extend('force', opts, { desc = '[M]olten [R]estart kernel' }))

      ---Testo dell'output se `buf` è il buffer di output di molten, altrimenti nil.
      ---@param buf integer
      ---@return string?
      local function molten_output_from(buf)
        if not (vim.api.nvim_buf_is_valid(buf) and vim.api.nvim_buf_is_loaded(buf)) then
          return nil
        end
        local ft = vim.api.nvim_get_option_value('filetype', { buf = buf })
        local name = vim.api.nvim_buf_get_name(buf)
        if ft ~= 'molten_output' and not name:match 'molten_output' and not name:match 'Molten' then
          return nil
        end
        local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
        local text = (table.concat(lines, '\n'):gsub('%s+$', ''))
        return text ~= '' and text or nil
      end

      ---Cerca l'output di molten prima tra le finestre, poi tra tutti i buffer.
      ---@return string?
      local function molten_output()
        for _, win in ipairs(vim.api.nvim_list_wins()) do
          if vim.api.nvim_win_is_valid(win) then
            local text = molten_output_from(vim.api.nvim_win_get_buf(win))
            if text then
              return text
            end
          end
        end
        for _, buf in ipairs(vim.api.nvim_list_bufs()) do
          local text = molten_output_from(buf)
          if text then
            return text
          end
        end
        return nil
      end

      map('n', '<leader>my', function()
        local text = molten_output()
        if not text then
          vim.notify('Nessun output di molten da copiare. Aprilo con <leader>mo', vim.log.levels.WARN)
          return
        end
        vim.fn.setreg('+', text)
        vim.fn.setreg('"', text)
        vim.notify 'Output di molten copiato negli appunti'
      end, vim.tbl_extend('force', opts, { desc = '[M]olten cop[Y] output' }))

      -- Send Molten cell output to Sidekick AI CLI (agy / gemini)
      map('n', '<leader>ma', function()
        local text = molten_output()
        if not text then
          vim.notify('Nessun output di molten da inviare. Esegui una cella e riprova (o aprilo con <leader>mo)', vim.log.levels.WARN)
          return
        end
        require('sidekick.cli').send {
          msg = 'Spiega questo output di una cella Python, evidenzia eventuali errori e cosa significano:\n\n```\n' .. text .. '\n```',
          submit = true,
        }
      end, vim.tbl_extend('force', opts, { desc = '[M]olten [A]sk AI (Sidekick)' }))

      map('n', '<leader>mt', function()
        local new_state = not vim.g.molten_virt_text_output
        vim.g.molten_virt_text_output = new_state
        pcall(function()
          vim.cmd('MoltenUpdateOption molten_virt_text_output ' .. tostring(new_state))
        end)
        if new_state then
          vim.notify 'Molten: virtual text abilitato'
        else
          vim.cmd 'MoltenHideOutput'
          vim.notify 'Molten: virtual text disabilitato'
        end
        pcall(function()
          vim.cmd 'doautocmd CursorMoved'
        end)
      end, vim.tbl_extend('force', opts, { desc = '[M]olten toggle [T]ext' }))
    end,
  },
}
