return {
  "Senal-D-A-Gunaratna/matugen.nvim",
  lazy = false,
  enabled = function()
    return vim.loop.os_gethostname() == "ltpug"
  end,
  priority = 1000,
  opts = {
    palette_path = "~/.cache/matugen/nvim-colors.json",
    -- load_theme = false,
    custom_templates = "~/.config/nvim/lua/matugen-templates",
  },
}
