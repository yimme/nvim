return {
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    build = ':TSUpdate',
    config = function()
      require('nvim-treesitter').install { 'vue', 'go', 'typescript', 'javascript', 'lua', 'graphql', 'css', 'scss', 'python', 'gdscript', 'rust' }

      vim.api.nvim_create_autocmd('FileType', {
        pattern = { 'vue', 'go', 'python', 'gdscript', 'rust' },
        group = vim.api.nvim_create_augroup('treesitter_setup', { clear = true }),
        callback = function(args)
          local buf = args.buf
          local filetype = args.match
          local language = vim.treesitter.language.get_lang(filetype) or filetype

          if not vim.treesitter.language.add(language) then
            return
          end

          vim.treesitter.start(buf, language)

          vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })

      -- Built-in treesitter selection (Nvim 0.12+): in Visual mode `an`/`in` grow/shrink, `]n`/`[n` move to siblings.
      -- `remap` is needed because `an` is itself a default mapping.
      vim.keymap.set('n', 'gnn', 'van', { remap = true, desc = 'Start incremental selection' })
    end,
  },
}
