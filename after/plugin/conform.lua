require("conform").setup({
  formatters_by_ft = {
	  ocaml = {"ocamlformat"},
	  cpp = {"clang-format"}
  },
  formatters = {
	  ["clang-format"] = {
		  prepend_args = {"-style=chromium"}
	  }
  },
  notify_no_formatters = true,
  format_on_save = {
	  timeout = 500
  },
})
