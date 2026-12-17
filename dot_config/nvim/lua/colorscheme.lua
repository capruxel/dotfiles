-- COLORSCHEME
-- use the matugen palette when it exists, otherwise fall back to gruvbox
local palette = vim.fn.expand("~/.cache/matugen/nvim-colors.json")

if vim.uv.fs_stat(palette) then
  require("matugen").setup({ palette_path = palette })
else
  vim.cmd.colorscheme("gruvbox")
end
