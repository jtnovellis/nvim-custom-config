-- ╔══════════════════════════════════════════════════════════════════╗
-- ║  Kanagawa Dragon — sober, muted palette on a TRUE BLACK background  ║
-- ║  Warm smoky greys + desaturated accents. WCAG-AA text contrast.    ║
-- ╚══════════════════════════════════════════════════════════════════╝
--
-- We override the dragon theme so its near-black `#181616` becomes a true
-- `#000000`, and let the colorscheme's own muted highlights drive syntax —
-- no per-capture neon overrides (that was the old "vivid" look we dropped).

return {
  {
    "rebelot/kanagawa.nvim",
    name = "kanagawa",
    priority = 1000,
    opts = {
      compile = false,
      undercurl = true,
      commentStyle = { italic = true },
      functionStyle = {},
      keywordStyle = { italic = false, bold = true },
      statementStyle = { bold = true },
      typeStyle = {},
      transparent = false,
      dimInactive = true, -- subtly dim unfocused splits
      terminalColors = true,
      theme = "dragon",
      background = { dark = "dragon" },

      -- Force a true-black background everywhere the dragon theme uses its
      -- dark shades, while keeping floats one notch off-black for separation.
      colors = {
        theme = {
          all = {
            ui = {
              bg_gutter = "none", -- no grey block behind line numbers/signs
            },
          },
          dragon = {
            ui = {
              bg = "#000000", -- main editor background  (was #181616)
              bg_dim = "#000000", -- inactive / dimmed background
              bg_m3 = "#000000",
              bg_m2 = "#000000",
              bg_m1 = "#050505",
              bg_p1 = "#16161e", -- cursorline / visual base
              bg_p2 = "#1f1f28", -- selection
              bg_gutter = "#000000",
              float = {
                bg = "#050505", -- floating window body (just off-black)
                bg_border = "#050505",
              },
            },
          },
        },
      },

      -- A handful of polish overrides for plugins kanagawa doesn't natively
      -- theme as tightly (blink.cmp, snacks, borders). Uses live palette values.
      overrides = function(colors)
        local theme = colors.theme
        local p = colors.palette
        return {
          -- Seamless, borderless floats that read as "panels" on pure black
          NormalFloat = { bg = theme.ui.float.bg },
          FloatBorder = { bg = theme.ui.float.bg, fg = p.dragonBlack5 },
          FloatTitle = { bg = theme.ui.float.bg, fg = p.dragonBlue2, bold = true },

          -- Make the cursorline a quiet warm strip, not a hard block
          CursorLine = { bg = "#101010" },
          CursorLineNr = { fg = p.dragonYellow, bold = true },
          LineNr = { fg = p.dragonBlack5 },
          WinSeparator = { fg = p.dragonBlack4, bg = "#000000" },

          -- Pmenu / completion popups on off-black
          Pmenu = { fg = theme.ui.shade0, bg = theme.ui.float.bg },
          PmenuSel = { fg = "NONE", bg = p.dragonBlack4 },
          PmenuSbar = { bg = p.dragonBlack2 },
          PmenuThumb = { bg = p.dragonBlack5 },

          -- blink.cmp polish
          BlinkCmpMenu = { bg = theme.ui.float.bg },
          BlinkCmpMenuBorder = { bg = theme.ui.float.bg, fg = p.dragonBlack5 },
          BlinkCmpDoc = { bg = theme.ui.float.bg },
          BlinkCmpDocBorder = { bg = theme.ui.float.bg, fg = p.dragonBlack5 },
          BlinkCmpSignatureHelpBorder = { bg = theme.ui.float.bg, fg = p.dragonBlack5 },
          BlinkCmpLabelMatch = { fg = p.dragonBlue2, bold = true },

          -- Telescope / snacks pickers: layered off-black, no harsh borders
          TelescopeNormal = { bg = theme.ui.float.bg },
          TelescopeBorder = { bg = theme.ui.float.bg, fg = theme.ui.float.bg },
          TelescopePromptNormal = { bg = p.dragonBlack2 },
          TelescopePromptBorder = { bg = p.dragonBlack2, fg = p.dragonBlack2 },
          TelescopePromptTitle = { bg = p.dragonBlack2, fg = p.dragonBlue2, bold = true },
          TelescopeResultsTitle = { bg = theme.ui.float.bg, fg = theme.ui.float.bg },
          TelescopePreviewTitle = { bg = theme.ui.float.bg, fg = p.dragonGreen2, bold = true },

          -- snacks.nvim dashboard / picker accents
          SnacksDashboardHeader = { fg = p.dragonBlue2 },
          SnacksDashboardFooter = { fg = p.dragonAsh, italic = true },
          SnacksDashboardIcon = { fg = p.dragonYellow },
          SnacksDashboardKey = { fg = p.dragonOrange, bold = true },
          SnacksDashboardDesc = { fg = p.dragonGray },
          SnacksDashboardSpecial = { fg = p.dragonViolet },
          SnacksPickerDir = { fg = p.dragonAsh },

          -- Diagnostics: keep undercurls, mute the virtual text
          DiagnosticVirtualTextError = { fg = p.dragonRed, bg = "NONE" },
          DiagnosticVirtualTextWarn = { fg = p.dragonYellow, bg = "NONE" },
          DiagnosticVirtualTextInfo = { fg = p.dragonBlue, bg = "NONE" },
          DiagnosticVirtualTextHint = { fg = p.dragonAsh, bg = "NONE" },
          LspInlayHint = { fg = p.dragonBlack6, bg = "NONE", italic = true },

          -- Folds (nvim-ufo) should sit quietly on black
          Folded = { bg = "#0a0a0a", fg = p.dragonAsh },
          UfoFoldedFg = { fg = p.dragonAsh },
          UfoFoldedBg = { bg = "#0a0a0a" },

          -- Git signs in the gutter, restrained
          GitSignsAdd = { fg = p.dragonGreen, bg = "NONE" },
          GitSignsChange = { fg = p.dragonYellow, bg = "NONE" },
          GitSignsDelete = { fg = p.dragonRed, bg = "NONE" },
        }
      end,
    },
    config = function(_, opts)
      require("kanagawa").setup(opts)
      vim.cmd.colorscheme("kanagawa-dragon")
    end,
  },

  -- Tell LazyVim this is the active colorscheme
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "kanagawa-dragon",
    },
  },
}
