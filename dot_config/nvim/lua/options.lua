-- OPTIONS
-- enable ui2
local ok, pkg = pcall(require, "vim._core.ui2")
if ok then
  pkg.enable({ enable = true })
end

-- appearance
vim.o.winborder = "rounded"
vim.o.pumborder = "rounded"
vim.o.pumheight = 20

vim.o.showmode = false

vim.o.number = true
vim.o.relativenumber = true
vim.o.signcolumn = "yes"
vim.o.cursorline = true
vim.o.laststatus = 3
vim.o.cmdheight = 1

vim.o.list = true
vim.opt.listchars = {
  nbsp = "¬",
  tab = ">-",
  trail = "·",
  precedes = "«",
  extends = "»",
}

-- behavior
vim.o.scrolloff = 10

vim.o.smartindent = true
vim.o.shiftround = true
vim.o.expandtab = true
-- defaults only; a project's .editorconfig (built-in support) overrides these
vim.o.shiftwidth = 2
vim.o.tabstop = 2

vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.inccommand = "split"

-- managed by mini.completion, so I turn off the built-in one
-- vim.o.autocompletedelay = 500 -- ms
-- vim.o.autocomplete = true

vim.opt.completeopt = {
  "menuone",
  "nosort",
  "noselect",
  "fuzzy",
}

vim.o.wrap = false
vim.o.linebreak = true

vim.opt.spelllang = { "en_us", "cjk" }
vim.o.spelloptions = "camel"
local spell_dir = vim.fn.stdpath("config") .. "/spell"
vim.fn.mkdir(spell_dir, 'p')
local spellfiles = {
  spell_dir .. "/personal.utf-8.add",
  spell_dir .. "/technical.utf-8.add",
}
for _, file in ipairs(spellfiles) do
  if vim.fn.getftime(file) > vim.fn.getftime(file .. ".spl") then
    vim.cmd.mkspell({
      args = { file },
      bang = true,
    })
  end
end
vim.opt.spellfile = spellfiles
vim.api.nvim_create_autocmd("FileType", {
  group = require("utils").augroup("spell"),
  pattern = { "markdown", "text", "gitcommit" },
  callback = function()
    vim.opt_local.spell = true
  end,
  desc = "Enable spell checking for prose filetype",
})

vim.o.splitright = true
vim.o.splitbelow = true

vim.o.swapfile = false
vim.o.undofile = true
vim.o.confirm = true

vim.api.nvim_create_autocmd("TextYankPost", {
  group = require("utils").augroup("highlight_yank"),
  callback = function()
    vim.hl.hl_op()
  end,
  desc = "Highlight when yanking (copying) text",
})
