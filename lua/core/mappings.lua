vim.g.mapleader = ' '

vim.keymap.set('n', '<Leader>ff', '<cmd>lua require(\'fzf-lua\').files()<cr>', {noremap = true, silent = false})
vim.keymap.set('n', '<Leader>fg', '<cmd>lua require(\'fzf-lua\').grep()<cr>', {noremap = true, silent = false})
vim.keymap.set('n', '<Leader>fb', '<cmd>lua require(\'fzf-lua\').buffers()<cr>', {noremap = true, silent = false})

vim.keymap.set('n', 's', '<cmd>lua require(\'leap\').leap{}<cr>', {noremap = true, silent = false})
vim.keymap.set('n', 'S', '<cmd>lua require(\'leap\').leap{backward = true}<cr>', {noremap = true, silent = false})

vim.api.nvim_create_autocmd('LspAttach', {
  desc = 'LSP actions',
  callback = function()
	local bufmap = function(mode, lhs, rhs)
	  local opts = {buffer = true}
	  vim.keymap.set(mode, lhs, rhs, opts)
	end

	bufmap('n', 'gd', '<cmd>lua vim.lsp.buf.definition()<cr>')
	bufmap('n', 'gD', '<cmd>lua vim.lsp.buf.declaration()<cr>')

  end
})
