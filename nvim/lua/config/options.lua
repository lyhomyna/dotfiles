vim.cmd("colorscheme onedark")

vim.opt.shiftwidth=4
vim.opt.expandtab=false
vim.opt.number=true
vim.opt.cursorline=true
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.termguicolors = true
vim.api.nvim_set_hl(0, 'MatchParen', {
	bg = '#2a2a2a', 
	fg = nil,
})

-- Diagnostic
vim.diagnostic.config({
  virtual_text = false,
  signs = true,        
  underline = true,
  update_in_insert = false,
  severity_sort = true,
})
vim.api.nvim_create_autocmd("CursorHold", {
  callback = function()
    vim.diagnostic.open_float(nil, {
      focusable = false,
      close_events = { "BufLeave", "CursorMoved", "InsertEnter", "FocusLost" },
      border = "rounded",
      source = "always",
      prefix = "",
      scope = "cursor",
    })
  end,
})
vim.o.updatetime = 300
