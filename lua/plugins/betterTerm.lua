return {
  "CRAG666/betterTerm.nvim",
  keys = {
    {
      mode = { "n", "t" },
      "<A-;>",
      function()
        require("betterTerm").open(0)
      end,
      desc = "Open BetterTerm 0",
    },
    {
      mode = { "n", "t" },
      "<A-/>",
      function()
        require("betterTerm").open(1)
      end,
      desc = "Open BetterTerm 1",
    },
    {
      "<leader>tt",
      function()
        require("betterTerm").select()
      end,
      desc = "Select terminal",
    },
  },
  opts = {
    position = "bot",
    display = "float",
    size = 20,
    jump_tab_mapping = "<A-$tab>",
    startInserted = false,
    float_config = {
      relative = "editor",
      width = nil,
      height = 0.8,
      row = nil,
      col = nil,
      border = "rounded",
      anchor = nil,
      style = "minimal",
    },
  },
}
