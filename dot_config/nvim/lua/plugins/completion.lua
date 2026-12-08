local MiniSnippets = require('mini.snippets')
MiniSnippets.setup({
  snippets = {
    MiniSnippets.gen_loader.from_lang()
  },
  mappings = {
    expand = '<C-j>',
    jump_next = '<Tab>',
    jump_prev = '<S-Tab>',
    stop = '<C-c>',
  }
})
MiniSnippets.start_lsp_server({ match = false })

require("mini.completion").setup({
  delay = {
    completion = 200,
    info = 100,
    signature = 100,
  },
})

-- show mini.icons glyphs next to LSP kinds in the completion menu
-- (needs mini.icons set up first, see plugins/ui.lua)
require('mini.icons').tweak_lsp_kind()
