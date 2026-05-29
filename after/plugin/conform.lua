require("conform").setup({
  formatters_by_ft = {
	  ocaml = {"ocamlformat"}
  },
  notify_no_formatters = true,
  format_on_save = {
	  timeout = 500
  },
})
