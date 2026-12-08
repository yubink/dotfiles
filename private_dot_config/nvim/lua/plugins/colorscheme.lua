-- Light theme: pure white editor background, light grey side panels.
local white = "#FFFFFF"
local panel = "#F0F1F3" -- neo-tree / sidebar grey

return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
  },
  -- Add the ayu colorscheme plugin
  {
    "Shatur/neovim-ayu",
    name = "ayu",
    lazy = false, -- make sure it loads during startup
    priority = 1000, -- load before other start plugins
    config = function()
      require("ayu").setup({
        mirage = false, -- only affects the dark variant
        overrides = function()
          local colors = require("ayu.colors")
          return {
            -- Editor surfaces -> white
            Normal = { bg = white },
            NormalNC = { bg = white },
            NormalFloat = { bg = white },
            SignColumn = { bg = white },
            FoldColumn = { bg = white },
            EndOfBuffer = { bg = white },
            MsgArea = { bg = white },
            WinSeparator = { fg = colors.panel_shadow, bg = white },

            -- Side panels -> light grey
            NeoTreeNormal = { fg = colors.fg, bg = panel },
            NeoTreeNormalNC = { fg = colors.fg, bg = panel },
            NeoTreeEndOfBuffer = { fg = panel, bg = panel },
            NeoTreeWinSeparator = { fg = colors.panel_shadow, bg = panel },
            NeoTreeStatusLine = { fg = colors.fg, bg = panel },
            NeoTreeStatusLineNC = { fg = colors.fg_idle, bg = panel },
            NeoTreeCursorLine = { bg = colors.line },
            NeoTreeTabInactive = { fg = colors.fg_idle, bg = panel },
            NeoTreeTabSeparatorInactive = { fg = panel, bg = panel },
          }
        end,
      })
    end,
  },

  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin-latte",
    },
  },
}
