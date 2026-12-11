-- Overrides on top of nvim-lspconfig's vue_ls (which forwards tsserver requests to vtsls)
return {
  init_options = {
    vue = {
      hover = {
        rich = true,
      },
    },
  },
}
