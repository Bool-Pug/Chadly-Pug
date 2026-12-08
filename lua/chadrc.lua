-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "chadracula-evondev",
  transparency = true,

  hl_override = {
    Comment = { italic = true },
    ["@comment"] = { italic = true },
  },
}

M.ui = {
  cmp = {
    lspkind_text = true,
    style = "default",
    format_colors = {
      lsp = true,
    },
  },

  telescope = {
    style = "bordered",
  },

  statusline = {
    enabled = true,
    theme = "vscode_colored",
    separator_style = "block",
  },

  tabufline = {
    enabled = true,
    lazyload = true,
    treeOffsetFt = "NvimTree",
    order = { "treeOffset", "buffers", "tabs", "btns" },
    bufwidth = 40,
    padding = 2,
  },
}

M.nvdash = {
  load_on_startup = true,
  header = {
    "                            ",
    " ██████╗██╗  ██╗ █████╗ ██████╗ ██╗  ██╗   ██╗    ██████╗ ██╗   ██╗ ██████╗ ",
    "██╔════╝██║  ██║██╔══██╗██╔══██╗██║  ╚██╗ ██╔╝    ██╔══██╗██║   ██║██╔════╝ ",
    "██║     ███████║███████║██║  ██║██║   ╚████╔╝     ██████╔╝██║   ██║██║  ███╗",
    "██║     ██╔══██║██╔══██║██║  ██║██║    ╚██╔╝      ██╔═══╝ ██║   ██║██║   ██║",
    "╚██████╗██║  ██║██║  ██║██████╔╝███████╗██║       ██║     ╚██████╔╝╚██████╔╝",
    " ╚═════╝╚═╝  ╚═╝╚═╝  ╚═╝╚═════╝ ╚══════╝╚═╝       ╚═╝      ╚═════╝  ╚═════╝ ",
    "                            ",
  },
}

return M
