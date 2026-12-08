-- ~/.config/nvim/ftplugin/java.lua

local success, jdtls = pcall(require, "jdtls")
if not success then
  return
end

-- Find your project root marker
local root_markers = { ".git", "mvnw", "gradlew", "pom.xml", "build.gradle" }
local root_dir = require("jdtls.setup").find_root(root_markers)

if root_dir == "" then
  return
end

-- Generate a unique workspace directory for each project inside your neovim data folder
local project_name = vim.fn.fnamemodify(root_dir, ":p:h:t")
local workspace_dir = vim.fn.stdpath "data" .. "/jdtls-workspace/" .. project_name

-- Get Mason installation path for jdtls
local mason_registry = require "mason-registry"
local jdtls_pkg = mason_registry.get_package "jdtls"
local jdtls_path = jdtls_pkg:get_install_path()

-- Determine OS configuration folder
local SYSTEM = "config_linux"
if vim.fn.has "mac" == 1 then
  SYSTEM = "config_mac"
elseif vim.fn.has "win32" == 1 then
  SYSTEM = "config_win"
end

local launcher_jar = vim.fn.glob(jdtls_path .. "/plugins/org.eclipse.equinox.launcher_*.jar")

local config = {
  cmd = {
    "java",
    "-Declipse.application=org.eclipse.jdt.ls.core.id1",
    "-Dosgi.bundles.defaultStartLevel=4",
    "-Declipse.product=org.eclipse.jdt.ls.core.product",
    "-Dlog.protocol=true",
    "-Dlog.level=ALL",
    "-Xmx1g",
    "--add-modules=ALL-SYSTEM",
    "--add-opens",
    "java.base/java.util=ALL-UNNAMED",
    "--add-opens",
    "java.base/java.lang=ALL-UNNAMED",
    "-jar",
    launcher_jar,
    "-configuration",
    jdtls_path .. "/" .. SYSTEM,
    "-data",
    workspace_dir,
    "--jvm-arg=-Djava.import.generatesMetadataFilesAtProjectRoot=false",
  },
  root_dir = root_dir,
  on_attach = require("nvchad.configs.lspconfig").on_attach,
  capabilities = require("nvchad.configs.lspconfig").capabilities,
}

jdtls.start_or_attach(config)
