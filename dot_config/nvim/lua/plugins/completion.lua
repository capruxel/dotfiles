local MiniSnippets = require("mini.snippets")
MiniSnippets.setup({
  snippets = {
    MiniSnippets.gen_loader.from_lang(),
  },
  mappings = {
    expand = "<C-j>",
    jump_next = "<Tab>",
    jump_prev = "<S-Tab>",
    stop = "<C-c>",
  },
})
MiniSnippets.start_lsp_server({ match = false })

local MiniCompletion = require("mini.completion")

-- Ordering: keep fuzzy filter/sort from 'completeopt', then arrange by kind.
-- Negative priority filters a kind out; otherwise higher comes first
-- (unlisted kinds = 100). Snippets stay in the menu but go last,
-- use <C-j> to expand a snippet directly by its trigger.
local kind_priority = { Text = -1, Snippet = 0 }
local process_items = function(items, base)
  return MiniCompletion.default_process_items(items, base, { kind_priority = kind_priority })
end

MiniCompletion.setup({
  delay = {
    completion = 200,
    info = 100,
    signature = 100,
  },
  lsp_completion = { process_items = process_items },
})

-- show mini.icons glyphs next to LSP kinds in the completion menu
-- (needs mini.icons set up first, see plugins/ui.lua)
require("mini.icons").tweak_lsp_kind()
