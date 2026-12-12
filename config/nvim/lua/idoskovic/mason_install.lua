-- Install mason packages that are not LSP servers (debug adapters, test runners).
-- LSP servers are installed by mason-lspconfig in plugins/lsp.lua.
local M = {}

function M.ensure_installed(names)
  local registry = require("mason-registry")
  registry.refresh(function()
    for _, name in ipairs(names) do
      local ok, pkg = pcall(registry.get_package, name)
      if ok and not pkg:is_installed() then
        pkg:install()
      end
    end
  end)
end

return M
