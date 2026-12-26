-- Colemak → Vim. Clipboard mappings override Y and D in normal and visual modes.
local colemak = {
  d = "g", e = "k", f = "e", g = "t", i = "l", j = "y", k = "n", l = "u",
  n = "j", o = "p", p = "r", r = "s", s = "d", t = "f", u = "i", y = "o",
}
for key, action in pairs(colemak) do
  vim.keymap.set("", key, action)
  vim.keymap.set("", key:upper(), action:upper())
end

local compound = { dd = "gg", df = "ge", dF = "gE", jj = "yy", jf = "yf", jF = "yF", gg = "tt", gG = "tT" }
for key, action in pairs(compound) do
  vim.keymap.set("", key, action)
end

-- Keep Ctrl motions available and avoid the Ctrl-i / Tab collision in terminals.
local function normal(key, action, desc)
  vim.keymap.set("n", "<leader>" .. key, action, { desc = desc })
end

normal("wh", "<C-w>h", "Focus left")
normal("wn", "<C-w>j", "Focus down")
normal("we", "<C-w>k", "Focus up")
normal("wi", "<C-w>l", "Focus right")
normal("w-", "<cmd>split<cr>", "Horizontal split")
normal("w\\", "<cmd>vsplit<cr>", "Vertical split")
normal("wq", "<cmd>close<cr>", "Close window")

normal("wH", "<cmd>vertical resize +5<cr>", "Resize left (wider)")
normal("wO", "<cmd>vertical resize -5<cr>", "Resize right (narrower)")
normal("wN", "<cmd>resize -3<cr>", "Resize bottom (shorter)")
normal("wI", "<cmd>resize +3<cr>", "Resize up (taller)")
normal("w=", "<C-w>=", "Equalize windows")

normal("tt", "<cmd>tabnew<cr>", "New tab")
normal("tn", "<cmd>tabnext<cr>", "Next tab")
normal("tp", "<cmd>tabprevious<cr>", "Previous tab")
normal("tx", "<cmd>tabclose<cr>", "Close tab")

-- Read literal keys until the first unbound key or interrupt.
local function repeat_mode(prompt, actions)
  return function()
    while true do
      vim.api.nvim_echo({ { prompt, "ModeMsg" } }, false, {})
      local ok, key = pcall(vim.fn.getcharstr)
      if not ok or not actions[key] then break end
      vim.cmd(actions[key])
      vim.cmd("redraw")
    end
    vim.cmd("echo ''")
  end
end

local resize = { h = "vertical resize +3", o = "vertical resize -3", i = "resize +2", n = "resize -2" }
resize.H, resize.O, resize.I, resize.N = resize.h, resize.o, resize.i, resize.n
resize["="] = "wincmd ="
normal("wr", repeat_mode("-- RESIZE --  h/o width · i/n height · = equalize · q/Esc exit", resize),
  "Resize mode (h/o/i/n)")

local tabs = {
  h = "tabprevious",
  i = "tabnext",
  H = "silent! tabmove -1",
  I = "silent! tabmove +1",
}
normal("tc", repeat_mode("-- TABS --  h/i switch · H/I move · q/Esc exit", tabs),
  "Tab mode (switch h/i, move H/I)")

-- Leave Esc available to the terminal application.
vim.keymap.set("t", "<C-g>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

vim.keymap.set({ "n", "v" }, "Y", '"+y')
vim.keymap.set({ "n", "v" }, "D", '"+d')
vim.keymap.set("n", "yY", '^"+y$')
vim.keymap.set("n", "dD", '^"+d$')
