-- Overrides on top of nvim-lspconfig's emmet_ls
return {
  -- Only where we want emmet; the default list also covers jsx/tsx, svelte, etc.
  filetypes = { 'html', 'css', 'scss', 'vue' },
  init_options = {
    html = {
      options = {
        ['bem_enabled'] = true,
      },
    },
    includeLanguages = {
      vue = 'html',
    },
  },
}
