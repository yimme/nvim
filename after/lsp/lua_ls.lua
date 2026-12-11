-- Overrides on top of nvim-lspconfig's lua_ls
return {
  settings = {
    Lua = {
      runtime = {
        version = 'LuaJIT',
      },
      diagnostics = {
        globals = { 'vim', 'Snacks' },
      },
      workspace = {
        checkThirdParty = false,
        library = {
          vim.env.VIMRUNTIME,
          vim.fn.stdpath 'config',
        },
      },
      telemetry = {
        enable = false,
      },
    },
  },
}
