local win_config = function()
  local height = math.floor(0.618 * vim.o.lines)
  local width = math.floor(0.618 * vim.o.columns)
  return {
    anchor = "NW",
    height = height,
    width = width,
    row = math.floor(0.5 * (vim.o.lines - height)),
    col = math.floor(0.5 * (vim.o.columns - width)),
  }
end

require("mini.pick").setup({
  window = {
    config = win_config,
  },
})
require("mini.extra").setup()

vim.keymap.set("n", "<leader>ff", "<cmd>Pick files<CR>", { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", "<cmd>Pick grep_live<CR>", { desc = "Live grep" })
vim.keymap.set("n", "<leader>fb", "<cmd>Pick buffers<CR>", { desc = "Find buffers" })
vim.keymap.set("n", "<leader>fh", "<cmd>Pick help<CR>", { desc = "Find help" })
vim.keymap.set("n", "<leader>fr", "<cmd>Pick resume<CR>", { desc = "Resume last picker" })
vim.keymap.set("n", "<leader>fd", "<cmd>Pick diagnostic<CR>", { desc = "Find diagnostics" })
vim.keymap.set("n", "<leader>fs", "<cmd>Pick lsp scope='document_symbol'<CR>", { desc = "Find LSP symbols" })
