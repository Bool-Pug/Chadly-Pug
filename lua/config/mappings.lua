local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<CR>", { silent = true, desc = "Clear search highlight" })

map("n", "<leader>w", "<cmd>write<CR>", { desc = "Save file" })
map("n", "<leader>q", "<cmd>quit<CR>", { desc = "Quit file" })
map("n", "<leader>wq", "<cmd>wq<CR>", { desc = "Save and Quit file" })
map("n", "<leader>ww", "<cmd>noautocmd write<CR>", { desc = "Save file without autocommands(format)" })

map("n", "<leader>ll", "<cmd>Lazy<CR>", { desc = "Open Lazy" })

map("n", "q<leader>", "")

map("n", "<leader>p", vim.diagnostic.open_float, { desc = "Line diagnostics" })
map("n", "<leader>/", "gcc", { desc = "Comment out line", remap = true })
map("v", "<leader>/", "gc", { desc = "Comment out line", remap = true })

map("n", "<C-h>", "<C-w><C-h>", { desc = "Window left" })
map("n", "<C-j>", "<C-w><C-j>", { desc = "Window down" })
map("n", "<C-k>", "<C-w><C-k>", { desc = "Window up" })
map("n", "<C-l>", "<C-w><C-l>", { desc = "Window right" })

map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

map("x", "<leader>p", [["_dP]], { desc = "Paste without yanking" })
map("i", "jk", "<Esc>", { desc = "Exit insert mode" })

map({ "x", "o" }, "<CR>", "an", { remap = true, desc = "Select around Node" })
map({ "x", "o" }, "<BS>", "in", { remap = true, desc = "Select inner Node" })

-- Neotree
map("n", "<leader>e", "<Cmd>Neotree<CR>", { desc = "Open Neotree filetree" })

-- Dashboard
map("n", "<leader>db", "<Cmd>Dashboard<CR>", { desc = "Open Dashboard" })

-- Telescope
local builtin = require "telescope.builtin"
-- General
map("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })
map("n", "<leader>fo", builtin.oldfiles, { desc = "Telescope find old files" })
map("n", "<leader>fw", builtin.live_grep, { desc = "Telescope live grep" })
map("n", "<leader>fi", builtin.current_buffer_fuzzy_find, { desc = "Telescope fuzzy find in buffer" })
map("n", "<leader>fb", builtin.buffers, { desc = "Telescope buffers" })
map("n", "<leader>fd", builtin.diagnostics, { desc = "Telescope diagnostics" })
-- Help
map("n", "<leader>fh", builtin.help_tags, { desc = "Telescope help tags" })
map("n", "<leader>fm", builtin.man_pages, { desc = "Telescope man pages" })
map("n", "<leader>wk", builtin.keymaps, { desc = "Telescope key bindings" })
map("n", "<leader>sp", builtin.spell_suggest, { desc = "Telescope spelling suggestions" })
-- LSP
map("n", "<leader>fr", builtin.lsp_references, { desc = "Telescope LSP references" })
map("n", "<leader>fs", builtin.lsp_document_symbols, { desc = "Telescope LSP Doc symbols" })
-- Git
map("n", "<leader>gt", builtin.git_status, { desc = "Telescope Git Status" })
map("n", "<leader>gb", builtin.git_branches, { desc = "Telescope Git Branches" })
-- Maybe Useful
map("n", "<leader>th", builtin.colorscheme, { desc = "Telescope colorschemes" })
map("n", "<leader>fq", builtin.quickfix, { desc = "Telescope quickfix list" })

-- Bufferline
map("n", "<leader>x", "<Cmd>bd<CR>", { desc = "Close buffer" })
map("n", "<leader>n", "<Cmd>tabnew<CR>", { desc = "New tab" })
map("n", "<leader><leader>", "<Cmd>e #<CR>", { desc = "Cycle most recent buffers" })
map("n", "<leader>1", "<Cmd>BufferLineGoToBuffer 1<CR>", { desc = "Bufferline goto buffer 1" })
map("n", "<leader>2", "<Cmd>BufferLineGoToBuffer 2<CR>", { desc = "Bufferline goto buffer 2" })
map("n", "<leader>3", "<Cmd>BufferLineGoToBuffer 3<CR>", { desc = "Bufferline goto buffer 3" })
map("n", "<leader>4", "<Cmd>BufferLineGoToBuffer 4<CR>", { desc = "Bufferline goto buffer 4" })
map("n", "<leader>5", "<Cmd>BufferLineGoToBuffer 5<CR>", { desc = "Bufferline goto buffer 5" })
map("n", "<leader>6", "<Cmd>BufferLineGoToBuffer 6<CR>", { desc = "Bufferline goto buffer 6" })
map("n", "<leader>7", "<Cmd>BufferLineGoToBuffer 7<CR>", { desc = "Bufferline goto buffer 7" })
map("n", "<leader>8", "<Cmd>BufferLineGoToBuffer 8<CR>", { desc = "Bufferline goto buffer 8" })
map("n", "<leader>9", "<Cmd>BufferLineGoToBuffer 9<CR>", { desc = "Bufferline goto buffer 9" })
map("n", "<leader>0", "<Cmd>BufferLineGoToBuffer 10<CR>", { desc = "Bufferline goto buffer 10" })

-- Code Actions
map({ "v", "n" }, "<leader>ca", require("actions-preview").code_actions)

-- Rename Token
map("n", "<leader>rn", vim.lsp.buf.rename)
