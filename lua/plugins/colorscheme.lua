-- Vercel Dark (Geist): https://vercel.com/geist/terminal
-- Built on catppuccin so its plugin integrations keep working: the Mocha palette is replaced with
-- Geist colors, and syntax follows Vercel's code blocks. The background stays transparent.

---@param c table<string, string>
local function highlights(c)
  local text = { fg = c.text }
  local secondary = { fg = c.overlay2 }
  local quiet = { fg = c.overlay1 }
  local border = { fg = c.surface2, bg = c.none }
  local title = { fg = c.text, bg = c.none, bold = true }

  -- Syntax roles, as in Vercel's --shiki-token-* variables
  local keyword = { fg = c.pink }
  local func = { fg = c.mauve }
  local constant = { fg = c.blue }
  local str = { fg = c.green }
  local param = { fg = c.yellow }

  local groups = {
    -- Editor
    WinBar = { bg = c.none },
    WinBarNC = { bg = c.none },
    SignColumn = { bg = c.none },
    FoldColumn = { bg = c.none },
    LineNr = { fg = c.surface2 },
    Folded = { fg = c.overlay2, bg = c.none },
    Directory = text,
    Title = title,
    FloatBorder = border,
    FloatTitle = title,
    PmenuBorder = border,
    MatchParen = { fg = c.text, bg = c.surface1, bold = true },
    CurSearch = { fg = c.base, bg = c.yellow },
    IncSearch = { fg = c.base, bg = c.yellow },
    Question = text,
    MoreMsg = text,
    Todo = { fg = c.base, bg = c.yellow, bold = true },
    -- mini.animate draws open/close through a float; it must have a bg to be visible
    MiniAnimateNormalFloat = { bg = c.surface0 },

    -- Syntax
    Constant = constant,
    Number = constant,
    Boolean = constant,
    Character = str,
    String = str,
    Identifier = text,
    Function = func,
    Statement = keyword,
    Conditional = keyword,
    Repeat = keyword,
    Label = keyword,
    Operator = keyword,
    Keyword = keyword,
    Exception = keyword,
    PreProc = keyword,
    Include = keyword,
    Macro = func,
    StorageClass = keyword,
    Structure = keyword,
    Type = func,
    Special = constant,
    Tag = str,
    Delimiter = text,

    ["@variable.builtin"] = constant,
    ["@variable.parameter"] = param,
    ["@variable.member"] = text,
    ["@property"] = text,
    ["@constant.builtin"] = constant,
    ["@module"] = func,
    ["@string.documentation"] = secondary,
    ["@string.regexp"] = str,
    ["@string.escape"] = str,
    ["@string.special.symbol"] = constant,
    ["@string.special.url"] = { fg = c.green, style = { "underline" } },
    ["@type.builtin"] = constant,
    ["@attribute"] = func,
    ["@constructor"] = func,
    ["@function.builtin"] = func,
    ["@function.macro"] = func,
    ["@keyword.function"] = keyword,
    ["@keyword.operator"] = keyword,
    ["@keyword.return"] = keyword,
    ["@keyword.export"] = keyword,
    ["@punctuation.bracket"] = text,
    ["@punctuation.special"] = keyword,
    ["@comment.todo"] = { fg = c.base, bg = c.yellow },
    ["@comment.note"] = { fg = c.base, bg = c.blue },
    ["@tag"] = str,
    ["@tag.builtin"] = str,
    ["@tag.tsx"] = constant, -- components; plain elements are @tag.builtin
    ["@tag.javascript"] = constant,
    ["@tag.attribute"] = func,
    ["@tag.delimiter"] = text,
    ["@function.builtin.bash"] = func,
    ["@variable.parameter.bash"] = text,
    ["@number.css"] = constant,
    ["@type.css"] = func,
    ["@type.tag.css"] = str,

    -- `const` bindings are blue in Vercel's code blocks; only the LSP can tell them apart
    ["@lsp.type.enumMember"] = constant,
    ["@lsp.typemod.variable.readonly"] = constant,

    -- Markdown
    ["@markup.strong"] = { fg = c.text, bold = true },
    ["@markup.italic"] = { fg = c.text, italic = true },
    ["@markup.heading"] = title,
    ["@markup.quote"] = secondary,
    ["@markup.link"] = str,
    ["@markup.link.label"] = keyword,
    ["@markup.link.url"] = { fg = c.green, style = { "underline" } },
    ["@markup.list"] = str,
    RenderMarkdownBullet = secondary,
    RenderMarkdownTableHead = title,
    RenderMarkdownTableRow = { fg = c.surface2 },

    -- Plugins: neutral chrome, color only for state and matches
    BlinkCmpMenuBorder = border,
    BlinkCmpMenuSelection = { bg = c.surface0 },
    BlinkCmpKindFunction = func,
    BlinkCmpKindMethod = func,
    BlinkCmpKindConstructor = func,
    BlinkCmpKindClass = func,
    BlinkCmpKindInterface = func,
    BlinkCmpKindKeyword = keyword,
    BlinkCmpKindConstant = constant,
    NoiceCmdlineIcon = secondary,
    NoiceCmdlinePopupBorder = border,
    NoiceCmdlinePopupBorderSearch = border,
    NoiceConfirmBorder = border,
    SnacksIndentScope = { fg = c.surface2 },
    SnacksDashboardIcon = secondary,
    SnacksDashboardDesc = text,
    SnacksDashboardKey = quiet,
    SnacksDashboardFile = text,
    SnacksDashboardFooter = { fg = c.overlay1, style = {} },
    SnacksDashboardSpecial = text,
    TreesitterContextLineNumber = quiet,
    TreesitterContextBottom = { sp = c.surface1, underline = true },
    WhichKeyDesc = text,
    WhichKeyGroup = secondary,
  }

  for _, level in ipairs({ "Info", "Warn", "Debug", "Error", "Trace" }) do
    groups["SnacksNotifierTitle" .. level] = { style = { "bold" } }
  end
  for _, lang in ipairs({ "json", "jsonc", "yaml", "toml" }) do
    groups["@property." .. lang] = keyword
  end
  for _, lang in ipairs({ "css", "scss" }) do
    groups["@property." .. lang] = constant
    groups["@property.id." .. lang] = func
    groups["@property.class." .. lang] = func
  end
  for i = 1, 6 do
    groups["@markup.heading." .. i .. ".markdown"] = title
    groups["RenderMarkdownH" .. i] = title
    -- needs a real bg: render-markdown replaces an empty group with a diff color
    groups["RenderMarkdownH" .. i .. "Bg"] = { bg = i == 1 and c.surface0 or c.base }
  end
  return groups
end

return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    opts = {
      flavour = "mocha",
      transparent_background = true,
      float = { transparent = true, solid = false },
      term_colors = false, -- :terminal uses the Ghostty palette directly
      color_overrides = {
        mocha = {
          -- Neutrals: text, secondary, quiet, then borders and surfaces
          rosewater = "#EDEDED",
          flamingo = "#EDEDED",
          lavender = "#EDEDED",
          text = "#EDEDED",
          subtext1 = "#EDEDED",
          subtext0 = "#A0A0A0",
          overlay2 = "#A0A0A0",
          overlay1 = "#8F8F8F",
          overlay0 = "#7D7D7D",
          surface2 = "#454545",
          surface1 = "#2E2E2E",
          surface0 = "#1A1A1A",
          mantle = "#0A0A0A",
          base = "#000000",
          crust = "#000000",
          -- Accents
          pink = "#F75F8F",
          mauve = "#BF7AF0",
          red = "#E5484D",
          maroon = "#FE7573",
          peach = "#FFC983",
          yellow = "#F1A10D",
          green = "#63C174",
          teal = "#0AC5B3",
          sky = "#52A9FF",
          sapphire = "#97C9FE",
          blue = "#52A9FF",
        },
      },
      -- Vercel's code blocks are upright
      styles = {
        comments = {},
        conditionals = {},
        keywords = {},
        miscs = {},
      },
      lsp_styles = {
        virtual_text = { errors = {}, hints = {}, warnings = {}, information = {}, ok = {} },
      },
      integrations = {
        blink_cmp = { style = "bordered" },
        mini = { enabled = true },
        native_lsp = { enabled = true },
        lualine = {
          all = function(c)
            local b = { bg = c.surface0, fg = c.text }
            return {
              normal = { a = { bg = c.text, fg = c.base }, b = b },
              insert = { b = b },
              terminal = { b = b },
              command = { a = { bg = c.yellow }, b = b },
              visual = { b = b },
              replace = { b = b },
              inactive = { a = { fg = c.overlay1 }, b = { fg = c.overlay1 } },
            }
          end,
        },
      },
      custom_highlights = highlights,
    },
  },
  {
    "akinsho/bufferline.nvim",
    opts = function(_, opts)
      opts.highlights = function(...)
        local c = require("catppuccin.palettes").get_palette("mocha")
        return require("catppuccin.special.bufferline").get_theme({
          styles = { "bold" },
          custom = {
            all = {
              background = { fg = c.overlay1 },
              buffer_visible = { fg = c.overlay1 },
              duplicate = { fg = c.overlay0 },
              duplicate_visible = { fg = c.overlay0 },
              indicator_selected = { fg = c.text },
              tab_selected = { fg = c.text },
              close_button_selected = { fg = c.overlay1 },
              modified = { fg = c.yellow },
              modified_visible = { fg = c.yellow },
              modified_selected = { fg = c.yellow },
            },
          },
        })(...)
      end
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "catppuccin-mocha" },
  },
}
