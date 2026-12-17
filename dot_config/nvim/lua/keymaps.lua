-- KEYMAPS
-- See `:h vim.keymap.set()`, `:h mapping`, `:h keycodes`
vim.g.mapleader = vim.keycode("<space>")
vim.g.maplocalleader = vim.keycode("<space>")

vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>")
-- cancel search highlight manually or after a delay (built-in package)
vim.keymap.set("n", "<Esc>", "<cmd>nohl<CR>", { desc = "Clear search highlight", silent = true })
vim.cmd.packadd("nohlsearch")

vim.keymap.set("n", "<leader>r", "<cmd>restart<CR>", { desc = "Restart config :restart" })

vim.keymap.set("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Open float diagnostic windows" })

vim.keymap.set("n", "<leader>ts", function()
  local enabled = not vim.wo[0][0].spell
  vim.wo[0][0].spell = enabled
  vim.notify("Turn spell check " .. (enabled and "ON" or "OFF"))
end, { desc = "Toggle spell check" })
