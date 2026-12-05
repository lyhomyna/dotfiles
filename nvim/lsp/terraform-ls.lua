return {
	cmd = { vim.fn.stdpath("data").."/mason/bin/terraform-ls", "serve" },
	filetypes = { "terraform", "terraform-vars" },
	root_markers = { ".terraform", "main.tf", "terraform.tfvars", ".git" },
	capabilities = require('cmp_nvim_lsp').default_capabilities(),
}
