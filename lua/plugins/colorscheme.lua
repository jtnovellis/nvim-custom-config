-- Catppuccin Mocha with a fully transparent background (the terminal's color shows through).
-- Extends LazyVim's own catppuccin spec (integrations + bufferline theme are already wired there).
return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    opts = {
      flavour = "mocha",
      transparent_background = true,
      float = { transparent = true, solid = false },
      term_colors = true,
      styles = {
        comments = { "italic" },
        conditionals = { "italic" },
        keywords = { "italic" },
      },
      integrations = {
        blink_cmp = { style = "bordered" },
        mini = { enabled = true },
        native_lsp = { enabled = true },
      },
      custom_highlights = function(c)
        return {
          WinBar = { bg = c.none },
          WinBarNC = { bg = c.none },
          SignColumn = { bg = c.none },
          FoldColumn = { bg = c.none },
          LineNr = { fg = c.surface1 },
          FloatBorder = { fg = c.lavender, bg = c.none },
          FloatTitle = { fg = c.mauve, bg = c.none, bold = true },
          -- mini.animate draws open/close through a float; it must have a bg to be visible
          MiniAnimateNormalFloat = { bg = c.surface0 },
        }
      end,
    },
  },
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "catppuccin-mocha" },
  },
}
