require('nvim-treesitter.configs').setup({
ensure_installed = { 'cpp', 'lua', 'vimdoc', 'markdown', 'ocaml' },
highlight = {
	enable = true,
	additional_vim_regex_highlighting = false,
	},
})
