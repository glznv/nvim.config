require('blink.cmp').setup({
	-- 'default': <C-y> accept, <C-n>/<C-p> select, <C-space> open menu / docs,
	-- <C-e> close, <Tab>/<S-Tab> jump inside snippets.
	-- Switch to 'enter' or 'super-tab' if you prefer accepting with <CR>/<Tab>.
	keymap = { preset = 'default' },

	appearance = {
		nerd_font_variant = 'mono',
	},

	completion = {
		documentation = { auto_show = true, auto_show_delay_ms = 300 },
		menu = {
			draw = {
				-- no icons, consistent with lualine's icons_enabled = false
				columns = { { 'label', 'label_description', gap = 1 }, { 'kind' } },
			},
		},
	},

	signature = { enabled = true },

	sources = {
		default = { 'lsp', 'path', 'snippets', 'buffer' },
	},

	-- Uses the prebuilt Rust matcher (downloaded automatically because the
	-- submodule is pinned to a release tag); silently falls back to the Lua
	-- implementation if the binary isn't available.
	fuzzy = { implementation = 'prefer_rust' },
})
