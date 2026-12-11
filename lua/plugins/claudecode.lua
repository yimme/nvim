return {
  'coder/claudecode.nvim',
  dependencies = { 'folke/snacks.nvim' },
  opts = {
    terminal = {
      snacks_win_opts = {
        -- Ctrl-h/j/k/l leave terminal mode and move to the next window or tmux
        -- pane, only in the Claude buffer. Claude Code loses Ctrl-j (new line),
        -- Ctrl-k (delete to end of line) and Ctrl-l (redraw)
        on_buf = function(win)
          local moves = { h = 'Left', j = 'Down', k = 'Up', l = 'Right' }
          for key, dir in pairs(moves) do
            vim.keymap.set('t', '<C-' .. key .. '>', '<C-\\><C-n><Cmd>TmuxNavigate' .. dir .. '<CR>', {
              buffer = win.buf,
              desc = 'Move ' .. dir:lower() .. ' from Claude',
            })
          end
        end,
      },
    },
  },
  keys = {
    { '<leader>a', nil, desc = 'AI/Claude Code' },
    { '<leader>ac', '<cmd>ClaudeCode<cr>', desc = 'Toggle Claude' },
    { '<leader>af', '<cmd>ClaudeCodeFocus<cr>', desc = 'Focus Claude' },
    { '<leader>ar', '<cmd>ClaudeCode --resume<cr>', desc = 'Resume Claude' },
    { '<leader>aC', '<cmd>ClaudeCode --continue<cr>', desc = 'Continue Claude' },
    { '<leader>ab', '<cmd>ClaudeCodeAdd %<cr>', desc = 'Add current buffer' },
    { '<leader>as', '<cmd>ClaudeCodeSend<cr>', mode = 'v', desc = 'Send to Claude' },
    -- Diff management
    { '<leader>aa', '<cmd>ClaudeCodeDiffAccept<cr>', desc = 'Accept diff' },
    { '<leader>ad', '<cmd>ClaudeCodeDiffDeny<cr>', desc = 'Deny diff' },
  },
}
