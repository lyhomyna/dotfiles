return {
  cmd = { 'yaml-language-server', '--stdio' },
  filetypes = { 'yaml', 'yaml.docker-compose' },
  capabilities = require('cmp_nvim_lsp').default_capabilities(),
  settings = {
    yaml = {
      schemas = {
        kubernetes = "/*.yaml",
      },
      validate = true,
      completion = true,
      hover = true,
    },
  },
}
