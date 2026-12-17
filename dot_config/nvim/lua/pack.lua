-- PLUGINS
-- declare every plugin here (keeps nvim-pack-lock.json in one place),
-- then configure each group in lua/plugins/*.lua

---@param repo string
local gh = function(repo)
  return "https://github.com/" .. repo
end

vim.pack.add({
  { src = gh("folke/lazydev.nvim") },
  { src = gh("destinio/rex-types") },
  { src = gh("mason-org/mason.nvim") },
  { src = gh("neovim/nvim-lspconfig") },
  { src = gh("b0o/schemastore.nvim") },
  { src = gh("nvim-treesitter/nvim-treesitter"), branch = "main" },
  { src = gh("Senal-D-A-Gunaratna/matugen.nvim") },
  { src = gh("ellisonleao/gruvbox.nvim") }, -- fallback when no matugen palette
  { src = gh("stevearc/oil.nvim") },
  { src = gh("stevearc/conform.nvim") },
  -- mini
  { src = gh("nvim-mini/mini.icons") },
  { src = gh("nvim-mini/mini.statusline") },
  { src = gh("nvim-mini/mini.notify") },
  { src = gh("nvim-mini/mini.pairs") },
  { src = gh("nvim-mini/mini.splitjoin") },
  { src = gh("nvim-mini/mini.snippets") },
  { src = gh("rafamadriz/friendly-snippets") },
  { src = gh("nvim-mini/mini.completion") },
  { src = gh("nvim-mini/mini.pick") },
  { src = gh("nvim-mini/mini.extra") },
  { src = gh("nvim-mini/mini-git") }, -- module name is `mini.git`
  { src = gh("nvim-mini/mini.diff") },
  { src = gh("nvim-mini/mini.ai") },
  { src = gh("nvim-mini/mini.clue") },
})

-- order matters: ui (mini.icons) first, completion before lsp.lua
require("plugins.lazydev")
require("plugins.ui")
require("plugins.editing")
require("plugins.completion")
require("plugins.git")
require("plugins.oil")
require("plugins.pick")
require("plugins.clue")
require("plugins.format")
