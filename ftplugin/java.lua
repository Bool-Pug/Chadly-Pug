-- ~/.config/nvim/ftplugin/java.lua

local jdtls = pcall(require, "jdtls")
if not jdtls then return end

-- Find your project root marker
local root_markers = { ".git", "mvnw", "gradlew", "pom.xml", "build.gradle" }
local root_dir = require("jdtls.setup").find_root(root_markers)

if root_dir == "" then
  return
end

-- Generate a unique workspace directory for each project inside your neovim data folder
local project_name = vim.fn.fnamemodify(root_dir, ":p:h:t")
local workspace_dir = vim.fn.stdpath("data") .. "/jdtls-workspace/" .. project_name

local config = {
  cmd = {
    "jdtls", -- Mason wrapper path handles the complex jar execution
    "-data", workspace_dir,
    "--jvm-arg=-Djava.import.generatesMetadataFilesAtProjectRoot=false", -- Keeps clean roots
  },
  root_dir = root_dir,
  -- Inherit NvChad's default LSP capabilities and attachments
  on_attach = require("nvchad.configs.lspconfig").on_attach,
  capabilities = require("nvchad.configs.lspconfig").capabilities,
}

require("jdtls").start_or_attach(config)
