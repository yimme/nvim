-- Split navigation
vim.keymap.set('n', '<C-h>', '<C-w>h')
vim.keymap.set('n', '<C-j>', '<C-w>j')
vim.keymap.set('n', '<C-k>', '<C-w>k')
vim.keymap.set('n', '<C-l>', '<C-w>l')

-- Multicursor (Nvim 0.13): the built-in clear key <C-l> is used for split navigation above,
-- so <Esc> in Normal mode clears all cursors in the buffer instead.
local mc_ns = vim.api.nvim_create_namespace 'nvim.multicursor'
vim.keymap.set('n', '<Esc>', function()
  vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
end, { desc = 'Clear multicursors' })
