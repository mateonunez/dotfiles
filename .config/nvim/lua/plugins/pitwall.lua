local dir = vim.fn.expand("~/.tmux/plugins/pitwall")
if vim.fn.isdirectory(dir) == 0 then
  dir = vim.fn.expand("~/source/mateonunez/repositories/ai/pitwall")
end

return {
  {
    -- The agent lanes pitwall tracks in tmux, from inside Neovim. The plugin ships in the pitwall repo
    -- (lua/pitwall); outside tmux there are no lanes, so it stays off.
    dir   = dir,
    name  = "pitwall",
    cond  = function()
      return vim.env.TMUX ~= nil and vim.fn.isdirectory(dir) == 1
    end,
    event = "VeryLazy", -- loaded early, so the statusline count refreshes in the background
    keys  = {
      { "<leader>pp", "<cmd>Pitwall<cr>",   desc = "pitwall: lanes (⏎ go · ^f open its folder · 1 2 3 answer)" },
      { "<leader>pc", "<cmd>PitwallCd<cr>", desc = "pitwall: cd this tab to a lane's folder" },
    },
    config = function() require("pitwall").setup() end,
  },
}
