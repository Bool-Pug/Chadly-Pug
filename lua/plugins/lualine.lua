return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  event = {
    "BufReadPost",
    "BufNewFile",
  },
  opts = {
    options = {
      theme = "auto",
      globalstatus = true,
    },

    extensions = { "lazy", "mason", "neo-tree" },
    sections = {
      lualine_a = { "mode" },
      lualine_b = { "branch", "diff", "diagnostics" },
      lualine_c = { "filename" },
      lualine_x = { "encoding", "fileformat", "filetype" },
      lualine_y = { "progress" },
      lualine_z = { "lsp_status" },
    },
  },
}
