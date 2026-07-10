return {
 "nvim-lua/plenary.nvim",

 {
   "nvchad/ui",
    config = function()
      require "nvchad"
    end
 },

 {
    "nvchad/base46",
    lazy = true,
    build = function()
      require("base46").load_all_highlights()
    end,
 },

  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },

  {
  	"nvim-treesitter/nvim-treesitter",
  	opts = {
  		ensure_installed = {
  			"vim", "lua", "vimdoc",
       "html", "css", "python",
       "kotlin", "java"
  		},
  	},
  },

  {
    'machakann/vim-highlightedyank',
    event = 'TextYankPost',
    config = function()
    end
  },

  {
    "manuuurino/autoread.nvim",
    lazy = false,
    config = function()
      require("autoread").setup({
        notify = true, -- The plugin's default notify system will now route directly to nvim-notify!
      })
    end,
  },

  {
    "iamironz/android-nvim-plugin",
    lazy = true,
    cmd = { "AndroidMenu" },
    cond = function()
      return os.getenv("ENABLE_ANDROID_NVIM") == "true"
    end,
    config = function()
      require("android").setup()
    end,
  },

  {
    "CRAG666/code_runner.nvim",
    config = function()
      require('code_runner').setup({
        filetype = {
          java = "cd $dir && javac $fileName && java $fileNameWithoutExt",
          kotlin = "cd $dir && kotlinc $fileName -include-runtime -d $fileNameWithoutExt.jar && java -jar $fileNameWithoutExt.jar",
          python = "python3 -u",
          typescript = "deno run",
          javascript = "node",
          cpp = "cd $dir && g++ $fileName -o $fileNameWithoutExt && ./$fileNameWithoutExt",
        },
      })
    end,
    -- Lazy load on command
    cmd = { "RunCode", "RunFile", "RunProject" },
  },

  {
    "mfussenegger/nvim-jdtls",
    lazy = true,
    filetype = "java"

  },

  {
    "folke/flash.nvim",
    event = "VeryLazy",
    ---@type Flash.Config
    opts = {},
    keys = {
      { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
      { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
      { "r", mode = "o", function() require("flash").remote() end, desc = "Remote Flash" },
      { "R", mode = { "o", "x" }, function() require("flash").treesitter_search() end, desc = "Treesitter Search" },
      { "<c-s>", mode = { "c" }, function() require("flash").toggle() end, desc = "Toggle Flash Search" },
    },
  }

}
