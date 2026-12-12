---@type vim.lsp.Config
return {
  settings = {
    basedpyright = {
      analysis = {
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        -- 'standard' gives strong type safety without overly noisy strict errors on untyped libs
        typeCheckingMode = 'standard',
      },
    },
  },
}
