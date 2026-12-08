-- KEYMAPS
-- See `:h vim.keymap.set()`, `:h mapping`, `:h keycodes`
vim.g.mapleader = vim.keycode("<space>")
vim.g.maplocalleader = vim.keycode("<space>")

vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>')
-- cancel search highlight manually or after a delay (built-in package)
vim.keymap.set('n', '<Esc>', '<cmd>nohl<CR>', { desc = 'Clear search highlight', silent = true })
vim.cmd.packadd('nohlsearch')

vim.keymap.set('n', '<leader>r', '<cmd>restart<CR>', { desc = 'Restart config :restart' })
vim.keymap.set('n', '<leader>cf', vim.lsp.buf.format, { desc = 'Format local buffer' })
