-- USER COMMANDS
local function complete_plugins(arglead)
  local names = vim.tbl_map(function(p)
    return p.spec.name
  end, vim.pack.get())
  return vim.tbl_filter(function(n)
    return vim.startswith(n, arglead)
  end, names)
end

vim.api.nvim_create_user_command("PackAdd", function(opts)
  vim.pack.add(opts.fargs)
end, { nargs = "+", desc = "Add plugins :PackAdd user/repo1 user/repo2" })

vim.api.nvim_create_user_command("PackDel", function(opts)
  vim.pack.del(opts.fargs)
end, { nargs = "+", complete = complete_plugins, desc = "Delete plugins (plugin need to unload)" })

vim.api.nvim_create_user_command("PackUpdate", function(opts)
  -- no args: update all
  vim.pack.update(#opts.fargs > 0 and opts.fargs or nil)
end, { nargs = "*", complete = complete_plugins, desc = "Update all plugins or specific ones" })

vim.api.nvim_create_autocmd("PackChanged", {
  group = require("utils").augroup("pack"),
  callback = function(ev)
    if ev.data.spec.name == "nvim-treesitter" and ev.data.kind == "update" then
      if not ev.data.active then
        vim.cmd.packadd("nvim-treesitter")
      end
      vim.cmd("TSUpdate")
    end
  end,
})
