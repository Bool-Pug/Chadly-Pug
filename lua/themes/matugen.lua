local M = {}

M.base_30 = {
	white = "#eddfe8",
	darker_black = "#130c12",
	black = "#181118",
	black2 = "#201920",
	one_bg = "#251d24",
	one_bg2 = "#2f282f",
	one_bg3 = "#3a323a", -- Sharper contrast for popups & menus
	grey = "#9c8c9a",
	grey_fg = "#50434f",
	grey_fg2 = "#d4c1d0",
	light_grey = "#eddfe8",
	red = "#ffb4ab",
	baby_pink = "#61385e",
	pink = "#ebb6e3",
	line = "#50434f", -- Sharper borders and split lines
	green = "#73d7d2",
	vibrant_green = "#00504d",
	nord_blue = "#efb8c9",
	blue = "#efb8c9",
	yellow = "#ebb6e3",
	sun = "#61385e",
	purple = "#73d7d2",
	dark_purple = "#00504d",
	teal = "#633b49",
	orange = "#93000a",
	cyan = "#efb8c9",
	statusline_bg = "#201920",
	lightbg = "#73d7d2",
	pmenu_bg = "#00504d",
	folder_bg = "#efb8c9",
}

M.base_16 = {
	base00 = "#181118", -- Default background
	base01 = "#201920", -- Lighter background (statuslines, status bars)
	base02 = "#3a323a", -- Selection background (Visual Mode / Active lines)
	base03 = "#9c8c9a", -- Comments, line numbers, dim text
	base04 = "#50434f", -- Dark foreground
	base05 = "#eddfe8", -- Default foreground, caret, delimiters
	base06 = "#eddfe8", -- Light foreground
	base07 = "#d4c1d0", -- Light background
	base08 = "#ffb4ab", -- Variables, XML tags, errors
	base09 = "#ebb6e3", -- Integers, boolean, constants
	base0A = "#ebb6e3", -- Classes, search highlight background
	base0B = "#73d7d2", -- Strings, inherited class
	base0C = "#efb8c9", -- Support, regular expressions
	base0D = "#d4c1d0", -- Functions, methods, attribute IDs
	base0E = "#73d7d2", -- Keywords, storage, selector
	base0F = "#93000a", -- Deprecated, opening/closing embedded language tags
}

M.type = "dark"

return M
