-- Debugging (nvim-dap). Kotlin: attach to a JVM started with JDWP on port 5005,
-- e.g. `./gradlew run --debug-jvm` or `./gradlew test --debug-jvm`.
-- The adapter (kotlin-debug-adapter) is installed through mason.
local function ensure_installed(name)
  local registry = require("mason-registry")
  registry.refresh(function()
    local ok, pkg = pcall(registry.get_package, name)
    if ok and not pkg:is_installed() then
      pkg:install()
    end
  end)
end

return {
  {
    "mfussenegger/nvim-dap",
    event = "VeryLazy",
    dependencies = {
      { "williamboman/mason.nvim", opts = {} },
      { "rcarriga/nvim-dap-ui", dependencies = { "nvim-neotest/nvim-nio" } },
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dapui")

      ensure_installed("kotlin-debug-adapter")

      dap.adapters.kotlin = {
        type = "executable",
        command = "kotlin-debug-adapter",
        args = { "--interpreter=vscode" },
      }

      dap.configurations.kotlin = {
        {
          type = "kotlin",
          request = "attach",
          name = "Attach to JVM (localhost:5005)",
          hostName = "localhost",
          port = 5005,
          timeout = 2000,
          -- Gradle/Maven project root of the current file, so the adapter can map sources.
          projectRoot = function()
            return vim.fs.root(0, {
              "settings.gradle.kts",
              "settings.gradle",
              "build.gradle.kts",
              "build.gradle",
              "pom.xml",
            }) or vim.fn.getcwd()
          end,
        },
      }

      dapui.setup()
      -- Open the UI when a session starts, close it when it ends.
      dap.listeners.after.event_initialized["dapui"] = function() dapui.open() end
      dap.listeners.before.event_terminated["dapui"] = function() dapui.close() end
      dap.listeners.before.event_exited["dapui"] = function() dapui.close() end

      vim.keymap.set("n", "<F5>", dap.continue, { desc = "Debug: start / continue" })
      vim.keymap.set("n", "<F6>", dap.terminate, { desc = "Debug: stop" })
      vim.keymap.set("n", "<F7>", dapui.toggle, { desc = "Debug: toggle UI" })
      vim.keymap.set("n", "<F10>", dap.step_over, { desc = "Debug: step over" })
      vim.keymap.set("n", "<F11>", dap.step_into, { desc = "Debug: step into" })
      vim.keymap.set("n", "<F12>", dap.step_out, { desc = "Debug: step out" })
      vim.keymap.set("n", "<leader>b", dap.toggle_breakpoint, { desc = "Debug: toggle breakpoint" })
      vim.keymap.set("n", "<leader>B", function()
        dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
      end, { desc = "Debug: conditional breakpoint" })
      vim.keymap.set({ "n", "v" }, "<leader>?", dapui.eval, { desc = "Debug: evaluate expression" })
    end,
  },
}
