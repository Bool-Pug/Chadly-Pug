local enable = vim.lsp.enable
local configure = vim.lsp.config

enable "prettier"
configure("prettier", {})

enable "lua-language-server"
configure("lua-language-server", {})

enable "stylua"
configure("stylua", {})
