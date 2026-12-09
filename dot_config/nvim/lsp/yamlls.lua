-- Use SchemaStore.nvim's catalog instead of yamlls' built-in SchemaStore
-- (setup from the schemastore.nvim README).
return {
  settings = {
    yaml = {
      schemaStore = {
        enable = false,
        -- Avoid TypeError: Cannot read properties of undefined (reading 'length')
        url = "",
      },
      schemas = require("schemastore").yaml.schemas(),
    },
  },
}
