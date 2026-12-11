local ensure_installed = { 'lua_ls', 'vue_ls', 'vtsls', 'cssls', 'gopls', 'emmet_ls', 'ty', 'postgres_lsp', 'yamlls', 'dockerls' }

return {
  'mason-org/mason-lspconfig.nvim',
  opts = {
    ensure_installed = ensure_installed,
    automatic_enable = {
      exclude = { 'vtsls', 'vue_ls' },
    },
  },
  dependencies = {
    -- Server configs (lsp/*.lua). Our own overrides live in after/lsp/ so they win over these.
    'neovim/nvim-lspconfig',
    { 'mason-org/mason.nvim', opts = {} },
    -- Formatters/linters (non-LSP tools); mason.nvim itself has no ensure_installed option
    {
      'WhoIsSethDaniel/mason-tool-installer.nvim',
      opts = {
        ensure_installed = { 'eslint_d', 'prettierd', 'stylua', 'ruff' },
      },
    },
  },
}
