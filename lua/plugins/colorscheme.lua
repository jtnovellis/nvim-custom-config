return {
  {
    "olimorris/onedarkpro.nvim",
    name = "onedarkpro",
    priority = 1000,
    config = function()
      require("onedarkpro").setup({
        colors = {
          onedark_vivid = {
            bg = "#08080d",
            fg = "#abb2bf",
            red = "#ef596f",
            orange = "#d19a66",
            yellow = "#e5c07b",
            green = "#89ca78",
            cyan = "#2bbac5",
            blue = "#4aa5f0",
            purple = "#d55fde",
            white = "#abb2bf",
            black = "#08080d",
            gray = "#5c6370",
            highlight = "#e5c07b",
            comment = "#5c6370",
          },
        },
        options = {
          transparent = false,
          terminal_colors = true,
          lualine_transparency = false,
        },
        highlights = {
          -- ╔══════════════════════════════════════════╗
          -- ║              BASE EDITOR                 ║
          -- ╚══════════════════════════════════════════╝
          Normal = { bg = "#08080d", fg = "#abb2bf" },
          NormalNC = { bg = "#08080d" },
          Comment = { fg = "#5c6370", italic = true },
          LineNr = { fg = "#3b3f4c" },
          CursorLineNr = { fg = "#e5c07b", bold = true },
          CursorLine = { bg = "#0e0e14" },
          ColorColumn = { bg = "#0e0e14" },
          SignColumn = { bg = "#08080d" },
          EndOfBuffer = { fg = "#08080d" },
          VertSplit = { fg = "#2c2c38", bg = "#08080d" },
          WinSeparator = { fg = "#3b3f4c", bg = "#08080d" },
          MatchParen = { fg = "#2bbac5", bold = true, underline = true },
          NonText = { fg = "#3b3f4c" },
          SpecialKey = { fg = "#3b3f4c" },
          Title = { fg = "#4aa5f0", bold = true },
          Directory = { fg = "#4aa5f0" },
          Cursor = { bg = "#abb2bf", fg = "#08080d" },
          TermCursor = { bg = "#abb2bf" },

          -- ╔══════════════════════════════════════════╗
          -- ║         SYNTAX / TREESITTER              ║
          -- ╚══════════════════════════════════════════╝

          -- Keywords: PURPLE
          ["@keyword"] = { fg = "#d55fde", bold = true },
          ["@keyword.return"] = { fg = "#d55fde", bold = true },
          ["@keyword.function"] = { fg = "#d55fde", bold = true },
          ["@keyword.operator"] = { fg = "#d55fde" },
          ["@keyword.conditional"] = { fg = "#d55fde", bold = true },
          ["@keyword.repeat"] = { fg = "#d55fde", bold = true },
          ["@keyword.import"] = { fg = "#d55fde" },
          ["@keyword.exception"] = { fg = "#d55fde", bold = true },
          ["@conditional"] = { fg = "#d55fde", bold = true },
          ["@repeat"] = { fg = "#d55fde", bold = true },
          ["@operator"] = { fg = "#2bbac5" },

          -- Functions: BLUE
          ["@function"] = { fg = "#4aa5f0", bold = true },
          ["@function.builtin"] = { fg = "#4aa5f0", bold = true },
          ["@function.call"] = { fg = "#4aa5f0" },
          ["@function.method"] = { fg = "#4aa5f0" },
          ["@function.method.call"] = { fg = "#4aa5f0" },
          ["@method"] = { fg = "#4aa5f0" },
          ["@method.call"] = { fg = "#4aa5f0" },
          ["@constructor"] = { fg = "#2bbac5" },

          -- Strings: GREEN
          ["@string"] = { fg = "#89ca78" },
          ["@string.escape"] = { fg = "#2bbac5" },
          ["@string.regex"] = { fg = "#89ca78", italic = true },
          ["@string.special"] = { fg = "#2bbac5" },
          ["@string.special.url"] = { fg = "#4aa5f0", italic = true, underline = true },

          -- Numbers/Constants: ORANGE
          ["@number"] = { fg = "#d19a66", bold = true },
          ["@number.float"] = { fg = "#d19a66" },
          ["@float"] = { fg = "#d19a66" },
          ["@boolean"] = { fg = "#d19a66", bold = true },
          ["@constant"] = { fg = "#d19a66", bold = true },
          ["@constant.builtin"] = { fg = "#d19a66", bold = true },

          -- Types: CYAN
          ["@type"] = { fg = "#2bbac5" },
          ["@type.builtin"] = { fg = "#2bbac5", bold = true },
          ["@type.definition"] = { fg = "#2bbac5" },

          -- Variables and properties
          ["@variable"] = { fg = "#abb2bf" },
          ["@variable.builtin"] = { fg = "#ef596f", italic = true },
          ["@variable.parameter"] = { fg = "#ef596f", italic = true },
          ["@variable.member"] = { fg = "#e5c07b" },
          ["@parameter"] = { fg = "#ef596f", italic = true },
          ["@field"] = { fg = "#e5c07b" },
          ["@property"] = { fg = "#e5c07b" },

          -- Modules/Namespaces
          ["@namespace"] = { fg = "#2bbac5", italic = true },
          ["@module"] = { fg = "#2bbac5", italic = true },
          ["@include"] = { fg = "#d55fde" },
          ["@attribute"] = { fg = "#d55fde", italic = true },

          -- Tags (HTML/JSX)
          ["@tag"] = { fg = "#ef596f" },
          ["@tag.attribute"] = { fg = "#d19a66" },
          ["@tag.delimiter"] = { fg = "#5c6370" },

          -- Punctuation
          ["@punctuation.bracket"] = { fg = "#7f848e" },
          ["@punctuation.delimiter"] = { fg = "#7f848e" },
          ["@punctuation.special"] = { fg = "#d55fde" },

          -- Comments
          ["@comment"] = { fg = "#5c6370", italic = true },
          ["@comment.error"] = { bg = "#ef596f", fg = "#08080d" },
          ["@comment.warning"] = { bg = "#e5c07b", fg = "#08080d" },
          ["@comment.todo"] = { bg = "#4aa5f0", fg = "#08080d" },
          ["@comment.note"] = { bg = "#d55fde", fg = "#08080d" },

          -- Markup
          ["@markup.heading"] = { fg = "#ef596f", bold = true },
          ["@markup.strong"] = { fg = "#d19a66", bold = true },
          ["@markup.italic"] = { italic = true },
          ["@markup.link.label"] = { fg = "#4aa5f0" },
          ["@markup.link.url"] = { fg = "#2bbac5", underline = true },
          ["@markup.raw"] = { fg = "#89ca78" },
          ["@markup.list"] = { fg = "#ef596f" },

          -- ╔══════════════════════════════════════════╗
          -- ║              GIT SIGNS                   ║
          -- ╚══════════════════════════════════════════╝
          GitSignsAdd = { fg = "#89ca78", bold = true },
          GitSignsChange = { fg = "#e5c07b", bold = true },
          GitSignsDelete = { fg = "#ef596f", bold = true },
          GitSignsChangeDelete = { fg = "#d19a66", bold = true },
          GitSignsUntracked = { fg = "#5c6370" },
          GitSignsAddNr = { fg = "#89ca78" },
          GitSignsChangeNr = { fg = "#e5c07b" },
          GitSignsDeleteNr = { fg = "#ef596f" },
          GitSignsAddStaged = { fg = "#5a8a5a", bold = true },
          GitSignsChangeStaged = { fg = "#8a7a4a", bold = true },
          GitSignsDeleteStaged = { fg = "#8a3a4a", bold = true },
          GitSignsCurrentLineBlame = { fg = "#3b3f4c", italic = true },

          -- Diff
          DiffAdd = { bg = "#0a1a0a" },
          DiffChange = { bg = "#1a1a0a" },
          DiffDelete = { bg = "#1a0a0c", fg = "#ef596f" },
          DiffText = { bg = "#1a1a10", fg = "#e5c07b", bold = true },

          -- ╔══════════════════════════════════════════╗
          -- ║          VISUAL / SEARCH                 ║
          -- ╚══════════════════════════════════════════╝
          Visual = { bg = "#1a1a2a" },
          VisualNOS = { bg = "#1a1a2a" },
          Search = { bg = "#2a2a10", fg = "#e5c07b", bold = true },
          IncSearch = { bg = "#e5c07b", fg = "#08080d", bold = true },
          CurSearch = { bg = "#d19a66", fg = "#08080d", bold = true },

          -- ╔══════════════════════════════════════════╗
          -- ║          LSP DIAGNOSTICS                 ║
          -- ╚══════════════════════════════════════════╝
          DiagnosticError = { fg = "#ef596f" },
          DiagnosticWarn = { fg = "#e5c07b" },
          DiagnosticInfo = { fg = "#4aa5f0" },
          DiagnosticHint = { fg = "#5c6370" },
          DiagnosticOk = { fg = "#89ca78" },
          DiagnosticUnderlineError = { sp = "#ef596f", undercurl = true },
          DiagnosticUnderlineWarn = { sp = "#e5c07b", undercurl = true },
          DiagnosticUnderlineInfo = { sp = "#4aa5f0", undercurl = true },
          DiagnosticUnderlineHint = { sp = "#5c6370", undercurl = true },
          LspInlayHint = { fg = "#3b3f4c", italic = true },

          -- ╔══════════════════════════════════════════╗
          -- ║          FLOATING WINDOWS                ║
          -- ╚══════════════════════════════════════════╝
          NormalFloat = { bg = "#040408" },
          FloatBorder = { bg = "#040408", fg = "#3b3f4c" },
          FloatTitle = { bg = "#040408", fg = "#4aa5f0", bold = true },

          -- ╔══════════════════════════════════════════╗
          -- ║             TELESCOPE                    ║
          -- ╚══════════════════════════════════════════╝
          TelescopeNormal = { bg = "#040408" },
          TelescopeBorder = { bg = "#040408", fg = "#2c2c38" },
          TelescopePromptNormal = { bg = "#0e0e14" },
          TelescopePromptBorder = { bg = "#0e0e14", fg = "#3b3f4c" },
          TelescopePromptPrefix = { fg = "#d55fde" },
          TelescopePromptTitle = { bg = "#d55fde", fg = "#08080d", bold = true },
          TelescopeResultsNormal = { bg = "#040408" },
          TelescopeResultsBorder = { bg = "#040408", fg = "#2c2c38" },
          TelescopeResultsTitle = { bg = "#4aa5f0", fg = "#08080d", bold = true },
          TelescopePreviewNormal = { bg = "#040408" },
          TelescopePreviewBorder = { bg = "#040408", fg = "#2c2c38" },
          TelescopePreviewTitle = { bg = "#89ca78", fg = "#08080d", bold = true },
          TelescopeSelection = { bg = "#1a1a2a", fg = "#e5c07b", bold = true },
          TelescopeSelectionCaret = { fg = "#d55fde" },
          TelescopeMatching = { fg = "#2bbac5", bold = true },

          -- ╔══════════════════════════════════════════╗
          -- ║             WHICH-KEY                    ║
          -- ╚══════════════════════════════════════════╝
          WhichKeyFloat = { bg = "#040408" },
          WhichKeyBorder = { fg = "#3b3f4c" },
          WhichKey = { fg = "#d55fde", bold = true },
          WhichKeyDesc = { fg = "#abb2bf" },
          WhichKeyGroup = { fg = "#4aa5f0", italic = true },
          WhichKeySeparator = { fg = "#3b3f4c" },
          WhichKeyValue = { fg = "#5c6370" },

          -- ╔══════════════════════════════════════════╗
          -- ║         COMPLETION MENU                  ║
          -- ╚══════════════════════════════════════════╝
          Pmenu = { bg = "#040408", fg = "#abb2bf" },
          PmenuSel = { bg = "#1a1a2a", fg = "#e5c07b", bold = true },
          PmenuSbar = { bg = "#0e0e14" },
          PmenuThumb = { bg = "#3b3f4c" },

          -- Blink.cmp
          BlinkCmpDocBorder = { bg = "#040408", fg = "#3b3f4c" },
          BlinkCmpMenuBorder = { bg = "#040408", fg = "#3b3f4c" },
          BlinkCmpSignatureHelpBorder = { bg = "#040408", fg = "#3b3f4c" },
          BlinkCmpLabel = { fg = "#abb2bf" },
          BlinkCmpLabelMatch = { fg = "#2bbac5", bold = true },
          BlinkCmpSource = { fg = "#5c6370" },
          BlinkCmpKindFunction = { fg = "#4aa5f0" },
          BlinkCmpKindMethod = { fg = "#4aa5f0" },
          BlinkCmpKindKeyword = { fg = "#d55fde" },
          BlinkCmpKindVariable = { fg = "#abb2bf" },
          BlinkCmpKindText = { fg = "#89ca78" },
          BlinkCmpKindClass = { fg = "#2bbac5" },
          BlinkCmpKindInterface = { fg = "#2bbac5" },
          BlinkCmpKindModule = { fg = "#2bbac5" },
          BlinkCmpKindProperty = { fg = "#e5c07b" },
          BlinkCmpKindField = { fg = "#e5c07b" },
          BlinkCmpKindValue = { fg = "#d19a66" },
          BlinkCmpKindEnum = { fg = "#2bbac5" },
          BlinkCmpKindSnippet = { fg = "#d55fde" },
          BlinkCmpKindConstant = { fg = "#d19a66" },
          BlinkCmpKindConstructor = { fg = "#2bbac5" },
          BlinkCmpKindStruct = { fg = "#2bbac5" },
          BlinkCmpKindEvent = { fg = "#d55fde" },
          BlinkCmpKindOperator = { fg = "#2bbac5" },
          BlinkCmpKindTypeParameter = { fg = "#2bbac5" },

          -- ╔══════════════════════════════════════════╗
          -- ║              NOICE                       ║
          -- ╚══════════════════════════════════════════╝
          NoiceCmdlinePopupBorder = { fg = "#3b3f4c" },
          NoiceCmdlinePopupTitle = { fg = "#4aa5f0", bold = true },
          NoiceCmdlineIcon = { fg = "#d55fde" },
          NoiceCmdlineIconSearch = { fg = "#e5c07b" },
          NoiceConfirmBorder = { fg = "#3b3f4c" },
          NoicePopupBorder = { fg = "#3b3f4c" },
          NoiceSplitBorder = { fg = "#3b3f4c" },

          -- ╔══════════════════════════════════════════╗
          -- ║             FLASH                        ║
          -- ╚══════════════════════════════════════════╝
          FlashBackdrop = { fg = "#3b3f4c" },
          FlashLabel = { fg = "#08080d", bg = "#e5c07b", bold = true },
          FlashCurrent = { fg = "#08080d", bg = "#4aa5f0", bold = true },

          -- ╔══════════════════════════════════════════╗
          -- ║          SNACKS DASHBOARD                ║
          -- ╚══════════════════════════════════════════╝
          SnacksDashboardHeader = { fg = "#d55fde" },
          SnacksDashboardFooter = { fg = "#5c6370", italic = true },
          SnacksDashboardIcon = { fg = "#4aa5f0" },
          SnacksDashboardKey = { fg = "#e5c07b", bold = true },
          SnacksDashboardDesc = { fg = "#abb2bf" },
          SnacksDashboardSpecial = { fg = "#d55fde" },
          SnacksDashboardTitle = { fg = "#4aa5f0", bold = true },
          SnacksDashboardDir = { fg = "#5c6370" },

          -- Snacks indent
          SnacksIndent = { fg = "#14141c" },
          SnacksIndentScope = { fg = "#3b3f4c" },

          -- ╔══════════════════════════════════════════╗
          -- ║             TROUBLE                      ║
          -- ╚══════════════════════════════════════════╝
          TroubleNormal = { bg = "NONE" },
          TroubleCount = { fg = "#d55fde", bold = true },
          TroubleFile = { fg = "#4aa5f0" },
          TroubleLocation = { fg = "#2bbac5" },

          -- ╔══════════════════════════════════════════╗
          -- ║         STATUSLINE / TABLINE             ║
          -- ╚══════════════════════════════════════════╝
          StatusLine = { bg = "#040408", fg = "#abb2bf", bold = true },
          StatusLineNC = { bg = "#040408", fg = "#5c6370" },
          TabLine = { bg = "#040408", fg = "#5c6370" },
          TabLineFill = { bg = "#040408" },
          TabLineSel = { bg = "#d55fde", fg = "#08080d" },
          WildMenu = { bg = "#d55fde", fg = "#08080d" },

          -- ╔══════════════════════════════════════════╗
          -- ║              FOLDING (nvim-ufo)          ║
          -- ╚══════════════════════════════════════════╝
          Folded = { bg = "#0e0e14", fg = "#5c6370" },
          FoldColumn = { fg = "#3b3f4c" },
          UfoFoldedBg = { bg = "#0e0e14" },
          UfoFoldedFg = { fg = "#5c6370" },
          UfoFoldedEllipsis = { fg = "#5c6370" },
          UfoPreviewSbar = { bg = "#0e0e14" },
          UfoPreviewThumb = { bg = "#3b3f4c" },
          UfoPreviewWinBar = { bg = "#040408", fg = "#4aa5f0" },
          UfoPreviewCursorLine = { bg = "#1a1a2a" },
          UfoPreviewBorder = { fg = "#3b3f4c" },

          -- ╔══════════════════════════════════════════╗
          -- ║              MISC                        ║
          -- ╚══════════════════════════════════════════╝
          SpellBad = { sp = "#ef596f", undercurl = true },
          SpellCap = { sp = "#e5c07b", undercurl = true },
          MiniIndentscopeSymbol = { fg = "#3b3f4c" },
        },
      })
      vim.cmd("colorscheme onedark_vivid")
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "onedark_vivid",
    },
  },
}
