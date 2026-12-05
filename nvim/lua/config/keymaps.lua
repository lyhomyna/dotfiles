local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<Esc>", { noremap = true, silent = true } )
map('n', '<Esc>', ':noh<CR><Esc>', { noremap = true, silent = true })
map('i', '<C-h>', '<cmd>lua vim.lsp.buf.signature_help()<CR>', { noremap = true, silent = true })
map("n", "<C-l>", ":TmuxNavigateRight<CR>", { remap=true, silent=true })
map("n", "<C-h>", ":TmuxNavigateLeft<CR>", { remap=true, silent=true })
map("n", "<C-k>", ":TmuxNavigateTop<CR>", { remap=true, silent=true })
map("n", "<C-j>", ":TmuxNavigateDown<CR>", { remap=true, silent=true })

-- Diagnostics
map("n", "]g", vim.diagnostic.goto_next)
map("n", "[g", vim.diagnostic.goto_prev)
map("n", "\\", ":lua toggle_diagnostics_virtual_text()<CR>", { noremap = true, silent = true })

-- LSP
map('n', 'gD', vim.lsp.buf.declaration, { noremap = true, silent = true })
map('n', 'gd', vim.lsp.buf.definition, { noremap = true, silent = true })
map('n', 'gi', vim.lsp.buf.implementation, { noremap = true, silent = true })
map('n', 'gK', vim.lsp.buf.signature_help, { noremap = true, silent = true })
map('n', 'K', vim.lsp.buf.hover, { noremap = true, silent = true })
map('n', '<space>D', vim.lsp.buf.type_definition, { noremap = true, silent = true })
map('n', '<space>rn', vim.lsp.buf.rename, { noremap = true, silent = true })
map('n', '<space>ca', vim.lsp.buf.code_action, { noremap = true, silent = true })
map('n', 'gr', vim.lsp.buf.references, { noremap = true, silent = true })
map('n', '<space>f', function() vim.lsp.buf.format({ async = true }) end, { noremap = true, silent = true })
map('n', 'z', vim.diagnostic.open_float, { noremap = true, silent = true })
map('n', '<space>z', vim.diagnostic.setloclist, { noremap = true, silent = true })
