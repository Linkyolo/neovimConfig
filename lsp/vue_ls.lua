-- Vue 3 Hybrid Mode: handles `<template>` and `<style>`, delegates `<script>` to `vtsls`.
-- Do not override `on_init` here so `nvim-lspconfig`'s built-in `tsserver/request` forwarding stays intact.
---@type vim.lsp.Config
return {
  filetypes = { 'vue' },
}
