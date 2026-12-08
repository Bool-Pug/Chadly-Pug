local formatters_by_ft = {
  lua = { "stylua" },
  python = { "ruff_fix", "ruff_format", lsp_format = "fallback" },

  -- Pseudo Text Formaters
  css = { "prettier" },
  html = { "prettier" },
  yaml = { "yamlfmt", "prettier" },
  markdown = { "prettier" },
  json = { "prettier" },
}

local options = {

  formatters_by_ft = formatters_by_ft,

  format_on_save = {
    -- These options will be passed to conform.format()
    timeout_ms = 500,
    lsp_fallback = true,
  },
}

return options
