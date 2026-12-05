local cmp = require('cmp')
local lspkind = require('lspkind')

cmp.setup({
  mapping = cmp.mapping.preset.insert({
	['<C-j>'] = cmp.mapping.select_next_item(),
    ['<C-k>'] = cmp.mapping.select_prev_item(),
    ['<C-b>'] = cmp.mapping.scroll_docs(-4),
    ['<C-f>'] = cmp.mapping.scroll_docs(4),
    ['<C-Space>'] = cmp.mapping.complete(),
    ['<C-e>'] = cmp.mapping.abort(),
    ['<CR>'] = cmp.mapping.confirm({ 
		select = true,
		behavior = cmp.ConfirmBehavior.Insert,
	}),
  }),
  sources = cmp.config.sources({
    { name = 'nvim_lsp' },
    -- { name = 'luasnip' },
  }),
  formatting = {
	fields = { "abbr", "kind", "menu" },
    format = lspkind.cmp_format({ 
		mode = "symbol_text",
		maxwidth = 50 })
	}
})
