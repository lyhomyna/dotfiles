return {
  cmd = { 'bash-language-server', 'start' },
  filetypes = { 'bash', 'sh' },
  capabilities = require('cmp_nvim_lsp').default_capabilities(),
}
