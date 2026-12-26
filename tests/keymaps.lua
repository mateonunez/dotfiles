-- Run from the checkout with nvim --headless -u NONE -i NONE -l tests/keymaps.lua
vim.g.mapleader = " "
dofile(".config/nvim/lua/config/keymaps.lua")

local function type_keys(keys)
  vim.api.nvim_feedkeys(vim.keycode(keys), "mx", false)
end

vim.api.nvim_buf_set_lines(0, 0, -1, false, { "abc", "def" })
type_keys("ni")
assert(vim.fn.line(".") == 2 and vim.fn.col(".") == 2)
type_keys("he")
assert(vim.fn.line(".") == 1 and vim.fn.col(".") == 1)
type_keys(" w\\")
assert(vim.fn.winnr("$") == 2)
type_keys(" wh")
local left = vim.api.nvim_get_current_win()
type_keys(" wi")
assert(vim.api.nvim_get_current_win() ~= left)
local width = vim.fn.winwidth(0)
type_keys(" wrhHq")
assert(vim.fn.winwidth(0) == width + 6)
type_keys(" wroo<Esc>")
assert(vim.fn.winwidth(0) == width)

type_keys(" tt")
assert(vim.fn.tabpagenr() == 2)
type_keys(" tchq")
assert(vim.fn.tabpagenr() == 1)
type_keys(" tcI<Esc>")
assert(vim.fn.tabpagenr() == 2 and vim.fn.winnr("$") == 2)
print("Neovim keymaps passed")
