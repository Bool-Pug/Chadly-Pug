require "nvchad.autocmds"

vim.api.nvim_create_autocmd("Signal", {
  pattern = "SIGUSR1",
  callback = function()
    -- 1. Clear Neovim's internal cache of lua/themes/matugen.lua
    package.loaded["themes.matugen"] = nil

    -- 2. Force NvChad's base46 engine to recompile & reload highlights
    require("base46").load_all_highlights()
  end,
})
