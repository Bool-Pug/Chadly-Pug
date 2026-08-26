return {
  "nvim-lua/plenary.nvim",

  {
    "nvchad/ui",
    config = function()
      require "nvchad"
    end,
  },

  {
    "nvchad/base46",
    lazy = true,
    build = function()
      require("base46").load_all_highlights()
    end,
  },

  {
    "williamboman/mason-lspconfig.nvim",
    lazy = false, -- Load on startup
    opts = {
      ensure_installed = {},
    },
  },

  {
    "stevearc/conform.nvim",
    event = "BufWritePre", -- uncomment for format on save
    opts = require "configs.conform",
  },

  {
    "nvim-tree/nvim-tree.lua",
    opts = require "configs.nvim-tree",
  },

  {
    "zapling/mason-conform.nvim",
    event = "VeryLazy",
    dependencies = { "williamboman/mason.nvim", "stevearc/conform.nvim" },
  },

  -- AUTO-LINTING setup
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      vim.api.nvim_create_autocmd({ "BufWritePost", "BufEnter", "InsertLeave" }, {
        callback = function()
          require("lint").try_lint()
        end,
      })
    end,
  },
  {
    "rshkarin/mason-nvim-lint",
    event = "VeryLazy",
    dependencies = { "williamboman/mason.nvim", "mfussenegger/nvim-lint" },
    opts = {
      -- Automatically hooks up linters installed via Mason to their default filetypes
      ignore_install = {},
    },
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
    lazy = false,
    build = ":TSUpdate",
    ensure_installed = {
      "vim",
      "lua",
      "vimdoc",
      "html",
      "css",
      "python",
      "kotlin",
      "java",
      "yaml",
      "bash",
      "swift",
    },
  },

  {
    "machakann/vim-highlightedyank",
    event = "TextYankPost",
    config = function() end,
  },

  {
    "manuuurino/autoread.nvim",
    lazy = false,
    config = function()
      require("autoread").setup {
        notify = true, -- The plugin's default notify system will now route directly to nvim-notify!
      }
    end,
  },

  {
    "iamironz/android-nvim-plugin",
    lazy = true,
    cmd = { "AndroidMenu" },
    cond = function()
      return os.getenv "ENABLE_ANDROID_NVIM" == "true"
    end,
    config = function()
      require("android").setup()
    end,
  },

  {
    "CRAG666/code_runner.nvim",
    config = function()
      require("code_runner").setup {
        mode = "tab",
        float = {
          border = "single",
        },
        filetype = {
          java = "cd $dir && javac $fileName && java $fileNameWithoutExt",
          kotlin = "cd $dir && kotlinc $fileName -include-runtime -d $fileNameWithoutExt.jar && java -jar $fileNameWithoutExt.jar",
          python = "python3 -u",
          typescript = "deno run",
          javascript = "node",
          cpp = "cd $dir && g++ $fileName -o $fileNameWithoutExt && ./$fileNameWithoutExt",
        },
      }
    end,
    -- Lazy load on command
    cmd = { "RunCode", "RunFile", "RunProject" },
  },

  {
    "mfussenegger/nvim-jdtls",
    lazy = true,
    filetype = "java",
  },

  {
    "folke/flash.nvim",
    event = "VeryLazy",
    ---@type Flash.Config
    opts = {},
    keys = {
      {
        "s",
        mode = { "n", "x", "o" },
        function()
          require("flash").jump()
        end,
        desc = "Flash",
      },
      {
        "S",
        mode = { "n", "x", "o" },
        function()
          require("flash").treesitter()
        end,
        desc = "Flash Treesitter",
      },
      {
        "r",
        mode = "o",
        function()
          require("flash").remote()
        end,
        desc = "Remote Flash",
      },
      {
        "R",
        mode = { "o", "x" },
        function()
          require("flash").treesitter_search()
        end,
        desc = "Treesitter Search",
      },
      {
        "<c-s>",
        mode = { "c" },
        function()
          require("flash").toggle()
        end,
        desc = "Toggle Flash Search",
      },
    },
  },
}
