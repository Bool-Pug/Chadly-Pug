local use_matugen = vim.loop.os_gethostname() == "ltpug"

return {
  {
    "Senal-D-A-Gunaratna/matugen.nvim",
    lazy = false,
    enabled = use_matugen,
    priority = 1000,
    opts = {
      palette_path = "~/.cache/matugen/nvim-colors.json",
      -- load_theme = false,
      custom_templates = "~/.config/nvim/lua/matugen-templates",
    },
  },
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    enabled = not use_matugen,
    config = function()
      require("catppuccin").setup {
        transparent_background = true, -- disables setting the background color.
      }
      vim.cmd.colorscheme "catppuccin"
    end,
  },
}
