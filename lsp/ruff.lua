---@type vim.lsp.Config
return {
  on_attach = function(client)
    -- Let `basedpyright` handle hover docs so `K` doesn't show duplicate popups
    client.server_capabilities.hoverProvider = false
  end,
}
