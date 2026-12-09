require("mini.pairs").setup({
  modes = { insert = true, command = true, terminal = false },
})

-- extra textobjects from mini.extra:
-- B buffer, D diagnostic, I indent, L line, N number (e.g. `yiB`, `dil`, `vaI`)
local gen_ai_spec = require("mini.extra").gen_ai_spec
require("mini.ai").setup({
  custom_textobjects = {
    B = gen_ai_spec.buffer(),
    D = gen_ai_spec.diagnostic(),
    I = gen_ai_spec.indent(),
    L = gen_ai_spec.line(),
    N = gen_ai_spec.number(),
  },
})

local splitjoin = require("mini.splitjoin")
splitjoin.setup({
  join = {
    hooks_post = {
      splitjoin.gen_hook.pad_brackets({
        brackets = { "%b{}" },
        pad = " ",
      }),
    },
  },
})
