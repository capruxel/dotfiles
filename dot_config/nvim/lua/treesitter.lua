-- TREESITTER
-- see https://github.com/nvim-treesitter/nvim-treesitter/blob/main/SUPPORTED_LANGUAGES.md
local treesitter = require("nvim-treesitter")

local ensure_installed = {
  "json",
  "python",
  "dockerfile",
  "fish",
  "toml",
  "yaml",
  "bash",
  "gotmpl",
}

-- chezmoi templates (*.tmpl) are detected as filetype "template"
vim.treesitter.language.register("gotmpl", "template")

treesitter.install(ensure_installed)

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "*" },
  group = require("utils").augroup("treesitter"),
  callback = function(args)
    local buf = args.buf
    local ft = vim.bo[buf].filetype
    local lang = vim.treesitter.language.get_lang(ft)
    if not lang then
      return
    end
    if vim.treesitter.language.add(lang) then
      vim.treesitter.start(buf, lang)
      if vim.treesitter.query.get(lang, "indent") then
        vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end
    end
  end,
})
