-- This file needs to have same structure as nvconfig.lua 
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :( 

---@type ChadrcConfig
local M = {}

M.base46 = {
	theme = "tokyonight",
  transparency = false,

	-- hl_override = {
	-- 	Comment = { italic = true },
	-- 	["@comment"] = { italic = true },
	-- },
}

M.ui = {
      tabufline = {
         lazyload = false
     }
}


M.ui = {
     cmp = {
       lspkind_text = true,
       style = "default", -- default/flat_light/flat_dark/atom/atom_colored
       format_colors = {
         lsp = true,
       },
     },

     telescope = { style = "bordered" }, -- borderless / bordered

     statusline = {
       enabled = true,
       theme = "vscode", -- default/vscode/vscode_colored/minimal
       -- default/round/block/arrow separators work only for default statusline theme
       -- round and block will work for minimal theme only
       separator_style = "arrow",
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
    }
  }

return M
