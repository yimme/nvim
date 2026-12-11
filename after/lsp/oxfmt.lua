-- Overrides on top of nvim-lspconfig's oxfmt
return {
  -- Only the filetypes we want oxfmt to format (the default also covers yaml, markdown, toml, html, ...)
  filetypes = {
    'javascript',
    'javascriptreact',
    'typescript',
    'typescriptreact',
    'vue',
    'json',
    'jsonc',
    'css',
    'scss',
    'graphql',
  },
  -- The server requests this section via workspace/configuration and won't format without it
  settings = {
    oxc_language_server = vim.empty_dict(),
  },
}
