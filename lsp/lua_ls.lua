---@type vim.lsp.Config
return {
  settings = {
    Lua = {
      completion = {
        callSnippet = 'Replace',
      },
      format = {
        -- Formatting is delegated to stylua via conform.nvim
        enable = false,
      },
    },
  },
}
