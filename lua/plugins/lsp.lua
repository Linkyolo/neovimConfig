return {
  { 'b0o/SchemaStore.nvim', lazy = true },

  { -- Main LSP Configuration (uses native Neovim 0.11+ `lsp/*.lua` + `vim.lsp.enable()`)
    'neovim/nvim-lspconfig',
    dependencies = {
      { 'mason-org/mason.nvim', opts = {} },
      'mason-org/mason-lspconfig.nvim',
      'WhoIsSethDaniel/mason-tool-installer.nvim',
    },
    config = function()
      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('config-lsp-attach', { clear = true }),
        callback = function(event)
          local map = function(keys, func, desc, mode)
            mode = mode or 'n'
            vim.keymap.set(mode, keys, func, { buf = event.buf, desc = 'LSP: ' .. desc })
          end

          -- Route navigation through Snacks picker while preserving Neovim 0.11+ `gr*` defaults
          -- (grn rename, gra code_action, grr references, gri implementation, grt type_def, grx codelens)
          map('gd', function()
            Snacks.picker.lsp_definitions()
          end, '[G]oto [D]efinition')
          map('grd', function()
            Snacks.picker.lsp_definitions()
          end, '[G]oto [D]efinition')
          map('gD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')
          map('grD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')
          map('grr', function()
            Snacks.picker.lsp_references()
          end, '[G]oto [R]eferences')
          map('gri', function()
            Snacks.picker.lsp_implementations()
          end, '[G]oto [I]mplementation')
          map('gI', function()
            Snacks.picker.lsp_implementations()
          end, '[G]oto [I]mplementation')
          map('grt', function()
            Snacks.picker.lsp_type_definitions()
          end, '[G]oto [T]ype Definition')
          map('<leader>D', function()
            Snacks.picker.lsp_type_definitions()
          end, 'Type [D]efinition')
          map('gO', function()
            Snacks.picker.lsp_symbols()
          end, 'Open Document Symbols')
          map('<leader>ds', function()
            Snacks.picker.lsp_symbols()
          end, '[D]ocument [S]ymbols')
          map('gW', function()
            Snacks.picker.lsp_workspace_symbols()
          end, 'Open Workspace Symbols')
          map('<leader>ws', function()
            Snacks.picker.lsp_workspace_symbols()
          end, '[W]orkspace [S]ymbols')

          -- Keep classic aliases alongside native `grn` / `gra`
          map('<leader>rn', vim.lsp.buf.rename, '[R]e[n]ame')
          map('<leader>ca', vim.lsp.buf.code_action, '[C]ode [A]ction', { 'n', 'x' })

          local client = vim.lsp.get_client_by_id(event.data.client_id)
          if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_documentHighlight, event.buf) then
            local highlight_augroup = vim.api.nvim_create_augroup('config-lsp-highlight', { clear = false })
            vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
              buf = event.buf,
              group = highlight_augroup,
              callback = vim.lsp.buf.document_highlight,
            })
            vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
              buf = event.buf,
              group = highlight_augroup,
              callback = vim.lsp.buf.clear_references,
            })
            vim.api.nvim_create_autocmd('LspDetach', {
              group = vim.api.nvim_create_augroup('config-lsp-detach', { clear = true }),
              callback = function(event2)
                vim.lsp.buf.clear_references()
                vim.api.nvim_clear_autocmds { group = 'config-lsp-highlight', buf = event2.buf }
              end,
            })
          end

          if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_inlayHint, event.buf) then
            map('<leader>th', function()
              vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf })
            end, '[T]oggle Inlay [H]ints')
          end
        end,
      })

      -- Server overrides live in `~/.config/nvim/lsp/<server>.lua` and are merged automatically
      -- on top of `nvim-lspconfig` defaults when enabled.
      -- Note: `blink.cmp` v1.x injects LSP capabilities into `vim.lsp.config('*', ...)` automatically.
      local lsp_servers = {
        'lua_ls',
        'basedpyright',
        'ruff',
        'vtsls',
        'vue_ls',
        'eslint',
        'cssls',
        'yamlls',
        'jsonls',
      }

      require('mason-lspconfig').setup {
        ensure_installed = lsp_servers,
        automatic_enable = true,
      }

      -- Non-LSP tools (formatters, debug adapters)
      local ensure_installed = vim.deepcopy(lsp_servers)
      vim.list_extend(ensure_installed, {
        'stylua',
        'prettier',
        'debugpy',
        'js-debug-adapter',
      })

      require('mason-tool-installer').setup {
        ensure_installed = ensure_installed,
      }
    end,
  },
}
