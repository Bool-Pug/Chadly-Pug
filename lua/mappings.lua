require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map({ "i", "v" }, "jk", "<ESC>", { remap = true })
map("n", "<leader>w", ":w<enter>")
map("n", "<leader>q", ":q<enter>")
map("n", "<leader>wq", ":wq<enter>")
map("n", "<leader>qq", ":q!<enter>")
map("n", "<leader>rc", ":RunCode<CR>", { desc = "Run Code" })
map("n", "<leader>rf", ":RunFile<CR>", { desc = "Run File" })
-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
map("n", "<leader>fr", "<cmd>Telescope lsp_references<CR>", { desc = "LSP Find References (Occurrences)" })
map("n", "<leader>fd", "<cmd>Telescope lsp_definitions<CR>", { desc = "LSP Go to Definition" })
map("n", "<leader>ds", "<cmd>Telescope lsp_document_symbols<CR>", { desc = "LSP Document Symbols" })
map("n", "<leader>ca", function()
  vim.lsp.buf.code_action()
end, { desc = "LSP Document Symbols" })

map("n", "<CR>", "van", { desc = "Select around current node", remap = true })
map("v", "<CR>", "an", { desc = "Select around current node", remap = true })

map("n", "<BS>", "vin", { desc = "Select inside current node", remap = true })
map("v", "<BS>", "in", { desc = "Select inside current node", remap = true })

-- Mappings and setup for git log keybinds

local float_opts = {
  row = 0.1,
  col = 0.1,
  width = 0.8,
  height = 0.8,
  border = "single",
}

local function terminalPopup(keybind, name, command, limited_quit_keymaps)
  map({ "n", "t" }, keybind, function()
    local nvterm = require "nvchad.term"
    nvterm.runner {
      pos = "float",
      id = name,
      cmd = command .. "; exit",
      float_opts = float_opts,
    }
    -- Set buffer-local mappings so Esc and q hide the terminal window
    local bufnr = vim.api.nvim_get_current_buf()
    local opts = { buffer = bufnr, silent = true }

    local close_term = function()
      if vim.api.nvim_buf_is_valid(bufnr) then
        vim.api.nvim_buf_delete(bufnr, { force = true })
      end
    end

    -- Pressing <Esc> or 'q' in terminal mode toggles/hides the window

    if limited_quit_keymaps >= 1 then
      map("t", "q", close_term)
    else
      map("t", "q", "q")
    end

    if limited_quit_keymaps >= 2 then
      vim.keymap.set("t", "<Esc>", close_term)
    else
      map("t", "<Esc>", "<Esc>")
    end
  end)
end

-- terminalPopup("<leader>gll", "gitLogTermLong", "git lg2; read", 2)
terminalPopup("<leader>gl", "gitLogTermShort", "git lg; read", 2)

terminalPopup("<leader>gc", "gitCommit", "git commit", 0)
terminalPopup("<leader>gp", "gitPush", "git push", 2)

-- Toggle Long Git Log Graph in a floating terminal window
-- map({ "n", "t" }, "<leader>gll", function()
--   local nvterm = require "nvchad.term"
--   local name = "gitLogTermLong"
--   nvterm.toggle {
--     pos = "float",
--     id = name,
--     cmd = "git lg2; read",
--     float_opts = float_opts,
--   }
--   -- Set buffer-local mappings so Esc and q hide the terminal window
--   local bufnr = vim.api.nvim_get_current_buf()
--   local opts = { buffer = bufnr, silent = true }
--
--   -- Pressing <Esc> or 'q' in terminal mode toggles/hides the window
--   vim.keymap.set("t", "<Esc>", function()
--     nvterm.toggle { id = name, pos = "float" }
--   end, opts)
--   vim.keymap.set("t", "q", function()
--     nvterm.toggle { id = name, pos = "float" }
--   end, opts)
-- end, { desc = "Long Git log graph (all branches)" })

-- -- Toggle Long Git Log Graph in a floating terminal window
-- map({ "n", "t" }, "<leader>gl", function()
--   local nvterm = require "nvchad.term"
--   local name = "gitLogTerm"
--   nvterm.toggle {
--     pos = "float",
--     id = name,
--     cmd = "git lg; read",
--     float_opts = float_opts,
--   }
--   -- Set buffer-local mappings so Esc and q hide the terminal window
--   local bufnr = vim.api.nvim_get_current_buf()
--   local opts = { buffer = bufnr, silent = true }
--
--   -- Pressing <Esc> or 'q' in terminal mode toggles/hides the window
--   vim.keymap.set("t", "<Esc>", function()
--     nvterm.toggle { id = name, pos = "float" }
--   end, opts)
--   vim.keymap.set("t", "q", function()
--     nvterm.toggle { id = name, pos = "float" }
--   end, opts)
-- end, { desc = "Git log graph (all branches)" })
