require 'config.lazy'
require 'config.options'
require 'config.keymaps'

vim.lsp.enable { 'vtsls', 'vue_ls', 'gopls', 'ty', 'oxlint', 'oxfmt', 'gdscript', 'rust_analyzer' }
