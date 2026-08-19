-- Add Mason's bin directory to the system path within Neovim
vim.env.PATH = vim.fn.stdpath "data" .. "/mason/bin:" .. vim.env.PATH

require("nvchad.configs.lspconfig").defaults()

----------------------------------------------------------------------
-- Cross-Device Java Helper for Kotlin Language Server
----------------------------------------------------------------------
local function get_kotlin_env()
  local env = {}
  local handle = io.popen "java -version 2>&1"
  if handle then
    local result = handle:read "*a"
    handle:close()

    -- If the host device is running Java 25, find a safe fallback path
    if result and (result:find 'version "25' or result:find "25%.%d") then
      local fallback_paths = {
        -- macOS paths
        "/opt/homebrew/opt/openjdk@21",
        "/opt/homebrew/opt/openjdk@17",
        "/Library/Java/JavaVirtualMachines/temurin-21.jdk/Contents/Home",
        "/Library/Java/JavaVirtualMachines/temurin-17.jdk/Contents/Home",
        -- Linux paths
        "/usr/lib/jvm/java-21-openjdk",
        "/usr/lib/jvm/java-17-openjdk",
        "/usr/lib/jvm/java-21-openjdk-amd64",
        "/usr/lib/jvm/java-17-openjdk-amd64",
      }
      for _, path in ipairs(fallback_paths) do
        if vim.fn.isdirectory(path) == 1 then
          env.JAVA_HOME = path
          env.JAVACMD = path .. "/bin/java"
          break
        end
      end
    end
  end
  return env
end

----------------------------------------------------------------------
-- 1. Enable standard non-Mason / custom LSPs
----------------------------------------------------------------------
local standard_servers = { "html", "cssls", "pyright", "gh_actions_ls", "yaml-language-server", "xcode-build-server" }
for _, server in ipairs(standard_servers) do
  vim.lsp.enable(server)
end

----------------------------------------------------------------------
-- 2. Process Mason installed servers (Deferring codebook)
----------------------------------------------------------------------
local mason_lsp_config = require "mason-lspconfig"
local installed_servers = mason_lsp_config.get_installed_servers()

for _, lsp in ipairs(installed_servers) do
  if lsp ~= "kotlin_language_server" then -- Handled separately below
    vim.lsp.enable(lsp)
  end
end

----------------------------------------------------------------------
-- 3. Configure and enable Kotlin separately
----------------------------------------------------------------------
vim.lsp.config("kotlin_language_server", {
  cmd_env = get_kotlin_env(),
})
vim.lsp.enable "kotlin_language_server"

----------------------------------------------------------------------
-- 4. Custom Server Configurations
----------------------------------------------------------------------
vim.lsp.config("gh_actions_ls", {
  filetypes = { "yaml.github" },
})

-- Swift / SourceKit configuration
local swift_lsp = {
  cmd = { vim.fn.has "mac" == 1 and vim.trim(vim.fn.system "xcrun -f sourcekit-lsp") or "sourcekit-lsp" },
  filetypes = { "swift", "c", "cpp", "objective-c", "objective-cpp" },
  root_markers = {
    "Package.swift",
    "compile_commands.json",
    ".git",
    ".sourcekit-lsp",
  },
  get_language_id = function(_, ftype)
    return ftype
  end,
  capabilities = {
    workspace = {
      didChangeWatchedFiles = {
        dynamicRegistration = true,
      },
    },
    textDocument = {
      diagnostic = {
        dynamicRegistration = true,
        relatedDocumentSupport = true,
      },
    },
  },
}

vim.lsp.config("sourcekit", swift_lsp)
vim.lsp.enable "sourcekit"
