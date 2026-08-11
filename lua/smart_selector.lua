local map = vim.keymap.set

-----------------------------------------------------------------------
-- Native Neovim Treesitter Incremental Selection (With History)
-----------------------------------------------------------------------
local node_stack = {}

-- Function to visually highlight a TSNode
local function select_node(node)
  if not node then
    return
  end
  local start_row, start_col, end_row, end_col = node:range()

  -- Set visual mode range accurately
  vim.api.nvim_win_set_cursor(0, { start_row + 1, start_col })
  vim.cmd "normal! v"
  vim.api.nvim_win_set_cursor(0, { end_row + 1, math.max(0, end_col - 1) })
end

-- Expand selection to the parent syntax node
local function expand_selection()
  local node = vim.treesitter.get_node()
  if not node then
    return
  end

  -- If starting fresh in normal mode, clear history stack
  if vim.fn.mode() ~= "v" and vim.fn.mode() ~= "V" then
    node_stack = {}
  end

  table.insert(node_stack, node)

  -- Select parent node if we are already in visual mode
  local parent = node:parent()
  if parent then
    select_node(parent)
  else
    select_node(node)
  end
end

-- Shrink selection back down to the previous syntax node
local function shrink_selection()
  if #node_stack == 0 then
    return
  end

  -- Pop the current parent node off the stack
  table.remove(node_stack)
  local previous_node = node_stack[#node_stack]

  if previous_node then
    select_node(previous_node)
  else
    -- Exit visual mode if we reach the original starting node
    vim.cmd "normal! \27"
  end
end

-- -------------------------------------------------------------------
-- Keymappings
-- -------------------------------------------------------------------
-- Ensures terminal ^M gets mapped to <CR> on macOS
map({ "n", "v" }, "^M", "<CR>", { remap = true })

-- Map Enter (<CR>) to expand syntax selection
map("n", "<CR>", expand_selection, { desc = "Init Treesitter selection" })
map("v", "<CR>", expand_selection, { desc = "Expand Treesitter selection" })

-- Map Backspace (<BS>) to shrink syntax selection
map("v", "<BS>", shrink_selection, { desc = "Shrink Treesitter selection" })
