-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "chadracula-evondev",
  transparency = false,

  hl_override = {
    Comment = { italic = true },
    ["@comment"] = { italic = true },
  },
}

M.ui = {
  tabufline = {
    lazyload = false,
  },
}

M.ui = {
  cmp = {
    lspkind_text = true,
    style = "default", -- default/flat_light/flat_dark/atom/atom_colored
    format_colors = {
      lsp = true,
    },
  },

  telescope = {
    style = "bordered",
  }, -- borderless / bordered

  statusline = {
    enabled = true,
    theme = "vscode_colored", -- default/vscode/vscode_colored/minimal
    -- default/round/block/arrow separators work only for default statusline theme
    -- round and block will work for minimal theme only
    separator_style = "block",
    order = nil,
    modules = nil,
  },

  -- lazyload it when there are 1+ buffers
  tabufline = {
    enabled = true,
    lazyload = true,
    treeOffsetFt = "NvimTree",
    order = { "treeOffset", "buffers", "tabs", "btns" },
    modules = nil,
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

require("telescope").setup {
  dependencies = { "nvim-treesitter/nvim-treesitter" },
  defaults = {
    -- Use "truncate", or a number like 3 for strict shortening
    path_display = { "smart" },
    pickers = {
      current_buffer_fuzzy_find = {
        previewer = true,
        layout_strategy = "horizontal",
      },
    },
  },
  pickers = {
    current_buffer_fuzzy_find = {
      previewer = true,
      layout_strategy = "horizontal",
    },
  },
}

vim.filetype.add {
  pattern = {
    [".*/%.github/workflows/.*%.ya?ml"] = "yaml.github",
  },
}

return M
