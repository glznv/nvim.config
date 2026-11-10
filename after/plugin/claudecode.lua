-- Claude Code IDE integration: runs `claude` in a split and talks to it over
-- the same WebSocket/MCP protocol as the VS Code extension, so Claude sees your
-- current selection, opens diffs in Neovim and can read LSP diagnostics.
-- Requires the `claude` CLI in $PATH.
require('claudecode').setup({
	-- If claude was installed via `claude migrate-installer`, point to it:
	-- terminal_cmd = vim.fn.expand('~/.claude/local/claude'),
	terminal = {
		split_side = 'right',
		split_width_percentage = 0.35,
		provider = 'native', -- built-in :terminal, no snacks.nvim needed
	},
})

local map = function(mode, lhs, rhs, desc)
	vim.keymap.set(mode, lhs, rhs, { noremap = true, silent = true, desc = desc })
end

map('n', '<Leader>ac', '<cmd>ClaudeCode<cr>', 'Toggle Claude')
map('n', '<Leader>af', '<cmd>ClaudeCodeFocus<cr>', 'Focus Claude')
map('n', '<Leader>ar', '<cmd>ClaudeCode --resume<cr>', 'Resume Claude session')
map('n', '<Leader>aC', '<cmd>ClaudeCode --continue<cr>', 'Continue last Claude session')
map('n', '<Leader>am', '<cmd>ClaudeCodeSelectModel<cr>', 'Select Claude model')
map('n', '<Leader>ab', '<cmd>ClaudeCodeAdd %<cr>', 'Add current buffer to Claude')
map('v', '<Leader>as', '<cmd>ClaudeCodeSend<cr>', 'Send selection to Claude')
map('n', '<Leader>aa', '<cmd>ClaudeCodeDiffAccept<cr>', 'Accept Claude diff')
map('n', '<Leader>ad', '<cmd>ClaudeCodeDiffDeny<cr>', 'Deny Claude diff')

