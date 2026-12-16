return {
  {
    "mason-org/mason.nvim",
    opts = {},
    cmd = "Mason",
    config = {
      firewall = {
        enabled = true,
        auto_managed = false,
      },
    },
  },
  {
    "mason-org/mason-lspconfig.nvim",
    opts = {},
    event = {
      "BufReadPost",
      "BufNewFile",
    },
    dependencies = {
      { "mason-org/mason.nvim", opts = {} },
      "neovim/nvim-lspconfig",
    },
  },
}
