require("mini.pairs").setup({
  modes = { insert = true, command = true, terminal = false },
})

local splitjoin = require("mini.splitjoin")
splitjoin.setup({
  join = {
    hooks_post = {
      splitjoin.gen_hook.pad_brackets({
        brackets = { "%b{}" },
        pad = " ",
      })
    }
  }
})
