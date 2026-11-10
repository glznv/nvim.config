local lspconfig = require('lspconfig')

-- advertise blink.cmp completion capabilities to every server
local capabilities = require('blink.cmp').get_lsp_capabilities()

lspconfig.lua_ls.setup({
	capabilities = capabilities,
	on_init = function(client)
		local path = client.workspace_folders[1].name
		if vim.uv.fs_stat(path..'/.luarc.json') or vim.uv.fs_stat(path..'/.luarc.jsonc') then
	  		return
	end

	client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua, {
	  runtime = {
		version = 'LuaJIT'
	  },
	  workspace = {
		checkThirdParty = false,
		library = {
		  vim.env.VIMRUNTIME,
		  '${3rd}/luv/library'
		}
	  }
	})
  end,
  settings = {
	Lua = {}
  }
})

lspconfig.ccls.setup({ capabilities = capabilities })
lspconfig.ocamllsp.setup({ capabilities = capabilities })
