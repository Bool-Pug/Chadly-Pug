return {
  "akinsho/bufferline.nvim",
  version = "*",
  dependencies = "nvim-tree/nvim-web-devicons",
  event = {
    "BufReadPre",
    "BufNewFile",
  },
  config = function()
    require("bufferline").setup {

      options = {
        mode = "buffers", -- set to "tabs" to only show tabpages instead
        themable = true,
        separator_style = "thick",

        always_show_bufferline = false,

        auto_toggle_bufferline = true,
      },
    }
  end,
}
