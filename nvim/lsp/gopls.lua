local mason_registry = require("mason-registry")
local servers = { "gopls" }

for _, name in ipairs(servers) do
  if not mason_registry.is_installed(name) then
    local pkg = mason_registry.get_package(name)
    pkg:install()
  end
end

-- https://nathan-long.com/blog/modern-javascript-tooling-in-neovim/
local on_attach = function(client, bufnr)
  -- Enable completion triggered by <c-x><c-o>
  vim.api.nvim_buf_set_option(bufnr, 'omnifunc', 'v:lua.vim.lsp.omnifunc')
  -- Mappings to magical LSP functions!
  local bufopts = { noremap=true, silent=true, buffer=bufnr }
  vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, bufopts)
  vim.keymap.set('n', 'gd', vim.lsp.buf.definition, bufopts)
  vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, bufopts)
  vim.keymap.set('n', 'gK', vim.lsp.buf.signature_help, bufopts)
  vim.keymap.set('n', 'K', vim.lsp.buf.hover, bufopts)
  vim.keymap.set('n', '<space>D', vim.lsp.buf.type_definition, bufopts)
  vim.keymap.set('n', '<space>rn', vim.lsp.buf.rename, bufopts)
  vim.keymap.set('n', '<space>ca', vim.lsp.buf.code_action, bufopts)
  vim.keymap.set('n', 'gr', vim.lsp.buf.references, bufopts)
  vim.keymap.set('n', '<space>f', function() vim.lsp.buf.format { async = true } end, bufopts)
  vim.keymap.set('n', '[d', vim.diagnostic.goto_prev, bufopts)
  vim.keymap.set('n', ']d', vim.diagnostic.goto_next, bufopts)
  vim.keymap.set('n', '<space>z', vim.diagnostic.setloclist, bufopts)
end

local capabilities = require('cmp_nvim_lsp').default_capabilities()

return {
	cmd = { "gopls" },                                   -- Command to start the language server
	filetypes = { "go", "gomod", "gowork", "gotmpl", "gosum" }, -- File types that this server will handle
	root_markers = { "go.mod", "go.work", ".git" },      -- Markers to identify the root of the project
	on_attach = on_attach,                               -- Function to run when the language server attaches to a buffer
	capabilities = capabilities,
      settings ={
		gopls = {
			completeUnimported=true,
			usePlaceholders=false,
			analyses={
			unusedparams=true,
			},
		},
    },
}
