require("oil").setup({
  columns = { "icon" },
  watch_for_changes = true,
})
vim.keymap.set("n", "-", "<cmd>Oil<CR>", { desc = "Open parent directory" })
