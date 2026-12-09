-- LSP
require("mason").setup()
vim.keymap.set("n", "<leader>cm", "<cmd>Mason<CR>", { desc = "open Mason" })

-- Mason packages backing the servers enabled below. Installed automatically
-- when missing (e.g. on a fresh machine after `chezmoi apply`).
local mason_packages = {
  "fish-lsp",
  "lua-language-server",
  "stylua",
  "ruff",
  "ty",
  "json-lsp",
  "yaml-language-server",
  "taplo",
  "bash-language-server",
  "shellcheck",
  "shfmt", -- bashls runs shellcheck for diagnostics
  "dockerfile-language-server",
}

local registry = require("mason-registry")
registry.refresh(function()
  for _, name in ipairs(mason_packages) do
    local ok, pkg = pcall(registry.get_package, name)
    if not ok then
      vim.notify("Mason: unknown package " .. name, vim.log.levels.WARN)
    elseif not pkg:is_installed() and not pkg:is_installing() then
      vim.notify("Mason: installing " .. name)
      pkg:install({}, function(success, err)
        vim.schedule(function()
          if success then
            vim.notify("Mason: installed " .. name .. " (reopen the buffer to attach)")
          else
            vim.notify("Mason: failed to install " .. name .. ": " .. tostring(err), vim.log.levels.ERROR)
          end
        end)
      end)
    end
  end
end)

vim.diagnostic.config({
  virtual_text = true,
  severity_sort = true,
})

vim.lsp.config("*", {
  capabilities = require("mini.completion").get_lsp_capabilities(),
})

vim.lsp.enable({
  "fish_lsp",
  "lua_ls",
  "ruff",
  "ty",
  "jsonls",
  "yamlls",
  "taplo",
  "bashls",
  "dockerls",
})

local augroup_lsp = require("utils").augroup("lsp_config")

vim.lsp.inlay_hint.enable()

vim.api.nvim_create_autocmd("LspAttach", {
  group = augroup_lsp,
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client.name == "ruff" then
      -- ty provides hover for Python; ruff's would duplicate it (per ruff docs)
      client.server_capabilities.hoverProvider = false
    end

    if client and client:supports_method("textDocument/definition") then
      vim.keymap.set("n", "gd", vim.lsp.buf.definition, {
        buf = args.buf,
        desc = "Go to definition",
      })
    end
  end,
})
