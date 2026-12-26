-- Colors from tmux theme (tmux.conf.local)
local colors = {
  bg      = "#0a0a0a",
  surface = "#1c1c1c",
  muted   = "#9ca3af",
  blue    = "#3080ff",
  amber   = "#f59e0b",
  red     = "#fb2c36",
  green   = "#00c758",
  text    = "#e5e7eb",
}

local function mode(accent)
  return {
    a = { fg = colors.bg, bg = accent, gui = "bold" },
    b = { fg = colors.text, bg = colors.surface },
    c = { fg = colors.muted, bg = colors.bg },
  }
end

local theme = {
  normal = mode(colors.amber),
  insert = mode(colors.blue),
  visual = mode(colors.red),
  replace = mode(colors.red),
  command = mode(colors.green),
  inactive = {
    a = { fg = colors.muted,  bg = colors.bg },
    b = { fg = colors.muted,  bg = colors.bg },
    c = { fg = colors.muted,  bg = colors.bg },
  },
}

return {
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    event = "VeryLazy",
    opts = {
      options = {
        theme                = theme,
        globalstatus         = true,
        section_separators   = { left = "", right = "" },
        component_separators = { left = "│", right = "│" },
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch", "diff" },
        lualine_c = {
          { "filename", path = 1 },
        },
        lualine_x = {
          { -- pitwall: agent lanes waiting on you (◆ asking, ✓ done), refreshed in the background
            function() return require("pitwall").status() end,
            cond  = function() return package.loaded.pitwall ~= nil end,
            color = { fg = colors.amber },
          },
          {
            "diagnostics",
            symbols = { error = " ", warn = " ", info = " ", hint = " " },
          },
        },
        lualine_y = { "filetype" },
        lualine_z = { "location", "progress" },
      },
      inactive_sections = {
        lualine_c = { { "filename", path = 1 } },
        lualine_x = { "location" },
      },
    },
  },
}
