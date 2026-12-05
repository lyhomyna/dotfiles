local ok, configs = pcall(require, 'nvim-treesitter.configs')
if ok then
  configs.setup {
    ensure_installed = { "bash", "terraform", "yaml", "hcl" },
    sync_install = false,
    auto_install = true,
    highlight = { enable = true },
  }
end
