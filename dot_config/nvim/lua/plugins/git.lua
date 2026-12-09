-- provides :Git and branch info for mini.statusline
require("mini.git").setup()

-- hunk signs (+ diff summary for mini.statusline)
-- default style is 'number' when 'number' is on; use the sign column instead
require("mini.diff").setup({
  view = { style = "sign" },
})
