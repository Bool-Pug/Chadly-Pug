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
    {
      mode = { "n", "t" },
      "<leader>gl",
      function()
        local term = require "betterTerm"
        term.open(1)
        term.send("git lg", 1, { clean = true, interrupt = true })
      end,
      desc = "Open git log",
    },
    {
      mode = { "n", "t" },
      "<leader>gp",
      function()
        local term = require "betterTerm"
        term.open(1)
        term.send("git push", 1, { clean = true, interrupt = true })
      end,
      desc = "git push",
    },
    {
      mode = { "n", "t" },
      "<leader>gc",
      function()
        local term = require "betterTerm"
        term.open(1)
        term.send("git commit", 1, { clean = true, interrupt = true })
      end,
      desc = "git commit",
    },
  },
  opts = {
    position = "bot",
    display = "float",
    size = 20,
    jump_tab_mapping = "<A-$tab>",
    startInserted = true,
    float_config = {
      relative = "editor",
      width = nil,
      height = 0.8,
      row = nil,
      col = nil,
      border = "double",
      anchor = nil,
      style = "minimal",
    },
    predefined = {
      { index = 0, name = "terminal" },
      { index = 1, name = "git" },
    },
  },
}
