-- Lazy-load SchemaStore.nvim only when yamlls actually starts (AWS CloudFormation/SAM,
-- docker-compose, GitHub Actions, Kubernetes, etc.)
---@type vim.lsp.Config
return {
  before_init = function(_, config)
    config.settings = config.settings or {}
    config.settings.yaml = vim.tbl_deep_extend('force', config.settings.yaml or {}, {
      schemaStore = { enable = false, url = '' },
      schemas = require('schemastore').yaml.schemas(),
    })
  end,
}
