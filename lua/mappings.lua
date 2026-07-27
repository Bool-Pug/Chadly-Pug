require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map("n", " w", ":w<enter>")
map("n", " q", ":q<enter>")
map("n", "<leader>rc", ":RunCode<CR>", { desc = "Run Code" })
map("n", "<leader>rf", ":RunFile<CR>", { desc = "Run File" })
-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
map("n", "<leader>fr", "<cmd>Telescope lsp_references<CR>", { desc = "LSP Find References (Occurrences)" })
map("n", "<leader>fd", "<cmd>Telescope lsp_definitions<CR>", { desc = "LSP Go to Definition" })
map("n", "<leader>ds", "<cmd>Telescope lsp_document_symbols<CR>", { desc = "LSP Document Symbols" })

-- Toggle Git Log Graph in a floating terminal window
map({ "n", "t" }, "<leader>gl", function()
  require("nvchad.term").toggle {
    pos = "float",
    id = "gitLogTerm",
    cmd = "git lg; read",
  }
end, { desc = "Git log graph (all branches)" })

-- Toggle Long Git Log Graph in a floating terminal window
map({ "n", "t" }, "<leader>gll", function()
  require("nvchad.term").toggle {
    pos = "float",
    id = "gitLogTermLong",
    cmd = "git lg2; read",
  }
end, { desc = "Long Git log graph (all branches)" })
