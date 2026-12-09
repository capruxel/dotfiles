-- NEOVIDE
-- only work when use neovide
vim.o.guifont = "Maple Mono NF CN:h13"
vim.opt.guicursor = {
  "n-v-c:block-Cursor",
  "i-ci-ve:ver25-iCursor",
  "r-cr:hor20-rCursor",
  "o:hor50-oCursor",
  "sm:block-smCursor",
  "t:block-TermCursor",
  "a:blinkwait200-blinkoff800-blinkon800",
}
vim.g.neovide_opacity = 0.9
vim.g.neovide_normal_opacity = 0.85
vim.g.neovide_cursor_smooth_blink = false

vim.g.neovide_fill_bottom_background = true
vim.g.neovide_floating_blur_amount_x = 2.0
vim.g.neovide_floating_blur_amount_y = 2.0
