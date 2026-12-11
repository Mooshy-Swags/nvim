
-- Clipboard

vim.g.clipboard = {
  name = 'OSC 52',
  copy = {
    ['+'] = require('vim.ui.clipboard.osc52').copy('+'),
    ['*'] = require('vim.ui.clipboard.osc52').copy('*'),
  },
  paste = {
    ['+'] = require('vim.ui.clipboard.osc52').paste('+'),
    ['*'] = require('vim.ui.clipboard.osc52').paste('*'),
  },
}

-- Mirror every yank to the system clipboard (+) while keeping the normal
-- unnamed register. Only yanks are copied (not deletes), and pastes still
-- read from nvim's own registers, so the OSC 52 paste query never blocks.
vim.api.nvim_create_autocmd('TextYankPost', {
  group = vim.api.nvim_create_augroup('YankToSystemClipboard', { clear = true }),
  callback = function()
    if vim.v.event.operator == 'y' then
      vim.fn.setreg('+', vim.fn.getreg(vim.v.event.regname ~= '' and vim.v.event.regname or '"'), vim.fn.getregtype('"'))
    end
  end,
})
