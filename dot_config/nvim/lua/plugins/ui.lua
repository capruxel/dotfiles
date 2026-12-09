require("mini.icons").setup()
require("mini.statusline").setup()

require("mini.notify").setup({
  content = {
    format = function(notif)
      return notif.msg
    end,
  },
})
