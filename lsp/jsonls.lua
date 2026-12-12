-- Lazy-load SchemaStore.nvim only when jsonls actually starts (not at Neovim startup)
---@type vim.lsp.Config
return {
  before_init = function(_, config)
    config.settings = config.settings or {}
    config.settings.json = vim.tbl_deep_extend('force', config.settings.json or {}, {
      schemas = require('schemastore').json.schemas(),
      validate = { enable = true },
    })
  end,
}
