-- LSP
require('mason').setup()
vim.keymap.set('n', '<leader>cm', '<cmd>Mason<CR>', { desc = 'open Mason' })

vim.diagnostic.config({
  virtual_text = true,
  severity_sort = true,
})

vim.lsp.config('*', {
  capabilities = require('mini.completion').get_lsp_capabilities(),
})

vim.lsp.enable({
  'fish_lsp',
  'lua_ls',
  'ruff', 'ty',
  'jsonls',
})

local augroup_lsp = require('utils').augroup('lsp_config')

vim.lsp.inlay_hint.enable()

vim.api.nvim_create_autocmd('LspAttach', {
  group = augroup_lsp,
  callback = function(args)
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, {
      buf = args.buf,
      desc = 'Go to definition'
    })
  end
})
