-- Java: jdtls (Eclipse JDT Language Server) through nvim-jdtls.
-- Started here only for the `java` filetype; it is NOT in the mason-lspconfig server list
-- (plugins/lsp.lua), so it never starts twice and never attaches to Kotlin buffers.
-- Debugging/tests use the java-debug-adapter and java-test bundles, run through nvim-dap.
local mason_pkgs = vim.fn.stdpath("data") .. "/mason/packages"

-- Project root: prefer the top of a multi-module build over a submodule's build file.
local function find_root()
  return vim.fs.root(0, { "mvnw", "gradlew", "settings.gradle", "settings.gradle.kts" })
    or vim.fs.root(0, { "pom.xml", "build.gradle", "build.gradle.kts" })
    or vim.fs.root(0, { ".git" })
end

-- Jar bundles that jdtls loads as plugins: debugger and test runner.
local function bundles()
  local jars = vim.fn.glob(
    mason_pkgs .. "/java-debug-adapter/extension/server/com.microsoft.java.debug.plugin-*.jar",
    true, true
  )
  for _, jar in ipairs(vim.fn.glob(mason_pkgs .. "/java-test/extension/server/*.jar", true, true)) do
    local name = vim.fn.fnamemodify(jar, ":t")
    -- These two are not jdtls plugins and break bundle loading.
    if name ~= "com.microsoft.java.test.runner-jar-with-dependencies.jar" and name ~= "jacocoagent.jar" then
      table.insert(jars, jar)
    end
  end
  return jars
end

local function on_attach(client, bufnr)
  require("idoskovic.lsp_shared").on_attach(client, bufnr)

  local jdtls = require("jdtls")
  -- Registers the "java" debug adapter; main classes are discovered when you press <F5>.
  jdtls.setup_dap({ hotcodereplace = "auto" })

  local function map(mode, lhs, rhs, desc)
    vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
  end
  map("n", "<leader>jt", jdtls.test_nearest_method, "Java: debug nearest test method")
  map("n", "<leader>jT", jdtls.test_class, "Java: debug test class")
  map("n", "<leader>jo", jdtls.organize_imports, "Java: organize imports")
  map("n", "<leader>jv", jdtls.extract_variable, "Java: extract variable")
  map("v", "<leader>jv", function() jdtls.extract_variable(true) end, "Java: extract variable")
  map("v", "<leader>jm", function() jdtls.extract_method(true) end, "Java: extract method")
end

local function start()
  local root = find_root()
  if not root then
    return
  end

  -- One jdtls workspace (index/cache) per project, outside the project tree.
  local workspace = vim.fn.stdpath("cache") .. "/jdtls/"
    .. vim.fn.fnamemodify(root, ":t") .. "-" .. vim.fn.sha256(root):sub(1, 8)

  local cmd = { "jdtls", "-data", workspace }
  local lombok = mason_pkgs .. "/jdtls/lombok.jar"
  if vim.uv.fs_stat(lombok) then
    table.insert(cmd, "--jvm-arg=-javaagent:" .. lombok)
  end

  local jdtls = require("jdtls")
  local extended = vim.deepcopy(jdtls.extendedClientCapabilities)
  extended.resolveAdditionalTextEditsSupport = true

  jdtls.start_or_attach({
    name = "jdtls",
    cmd = cmd,
    root_dir = root,
    capabilities = require("idoskovic.lsp_shared").capabilities(),
    on_attach = on_attach,
    init_options = {
      bundles = bundles(),
      extendedClientCapabilities = extended, -- enables jdt:// class file contents
    },
    settings = {
      java = {
        -- Download sources jars so go-to-definition into dependencies shows real code.
        maven = { downloadSources = true },
        eclipse = { downloadSources = true },
        configuration = { updateBuildConfiguration = "interactive" },
        -- Fallback when no sources jar exists: decompile the .class file.
        contentProvider = { preferred = "fernflower" },
        signatureHelp = { enabled = true },
        referencesCodeLens = { enabled = true },
        implementationsCodeLens = { enabled = true },
      },
    },
  })
end

return {
  {
    "mfussenegger/nvim-jdtls",
    ft = "java",
    dependencies = {
      { "williamboman/mason.nvim", opts = {} },
      "mfussenegger/nvim-dap",
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      require("idoskovic.mason_install").ensure_installed({ "jdtls", "java-debug-adapter", "java-test" })

      local dap = require("dap")
      dap.configurations.java = dap.configurations.java or {}
      table.insert(dap.configurations.java, {
        type = "java",
        request = "attach",
        name = "Attach to JVM (localhost:5005)",
        hostName = "localhost",
        port = 5005,
      })

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("idoskovic-jdtls", { clear = true }),
        pattern = "java",
        callback = start,
      })
      -- The buffer that triggered loading already fired FileType; start for it now.
      -- (start_or_attach reuses the running client, so a second call is harmless.)
      if vim.bo.filetype == "java" then
        start()
      end
    end,
  },
}
