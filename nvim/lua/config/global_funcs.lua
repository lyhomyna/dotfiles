-- Show all errors in file
local virtual_text_enabled = false
function _G.toggle_diagnostics_virtual_text()
  virtual_text_enabled = not virtual_text_enabled
  vim.diagnostic.config({ 
	  virtual_text = virtual_text_enabled 
  })
end
