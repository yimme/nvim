-- Overrides on top of nvim-lspconfig's rust_analyzer
return {
  settings = {
    ['rust-analyzer'] = {
      check = { command = 'clippy' },
      cargo = { allFeatures = true },
    },
  },
}
