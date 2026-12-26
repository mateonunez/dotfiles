return {
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts  = {
      check_ts  = true, -- use treesitter to detect pairs context
      fast_wrap = {
        map = "<M-e>", -- Alt+e: wrap nearest pair (M combos unaffected by Colemak noremap)
      },
    },
  },
}
