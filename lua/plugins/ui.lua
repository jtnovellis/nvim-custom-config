-- ╔══════════════════════════════════════════════════════════════════╗
-- ║  UI layer — all surfaces themed to the Kanagawa Dragon palette on  ║
-- ║  a true-black background. Sober, low-saturation, high readability. ║
-- ╚══════════════════════════════════════════════════════════════════╝
--
-- Dragon palette (for reference):
--   black0 #0d0c0c  black2 #1D1C19  black4 #282727  black6 #625e5a
--   white  #c5c9c5  gray   #a6a69c  ash    #737c73  blue2  #8ba4b0
--   green  #87a987  yellow #c4b28a  orange #b6927b  red    #c4746e
--   aqua   #8ea4a2  violet #8992a7  teal   #949fb5  pink   #a292a3

local C = {
  bg = "#000000",
  bg_alt = "#050505",
  raised = "#101010",
  black2 = "#1D1C19",
  black4 = "#282727",
  black5 = "#393836",
  black6 = "#625e5a",
  white = "#c5c9c5",
  gray = "#a6a69c",
  ash = "#737c73",
  blue = "#8ba4b0",
  green = "#87a987",
  yellow = "#c4b28a",
  orange = "#b6927b",
  red = "#c4746e",
  aqua = "#8ea4a2",
  violet = "#8992a7",
  teal = "#949fb5",
  pink = "#a292a3",
}

return {
  -- File icons, recolored to the muted dragon palette
  {
    "nvim-tree/nvim-web-devicons",
    opts = {
      color_icons = true,
      default = true,
      override_by_extension = {
        ["ts"] = { icon = "", color = C.blue, name = "TypeScript" },
        ["tsx"] = { icon = "", color = C.blue, name = "TypeScriptReact" },
        ["js"] = { icon = "", color = C.yellow, name = "JavaScript" },
        ["jsx"] = { icon = "", color = C.yellow, name = "JavaScriptReact" },
        ["json"] = { icon = "", color = C.orange, name = "Json" },
        ["md"] = { icon = "", color = C.blue, name = "Markdown" },
        ["yml"] = { icon = "", color = C.red, name = "Yaml" },
        ["yaml"] = { icon = "", color = C.red, name = "Yaml" },
        ["prisma"] = { icon = "", color = C.violet, name = "Prisma" },
        ["env"] = { icon = "", color = C.yellow, name = "Env" },
        [".env"] = { icon = "", color = C.yellow, name = "Env" },
        ["lock"] = { icon = "", color = C.ash, name = "Lock" },
        ["log"] = { icon = "", color = C.green, name = "Log" },
        ["dart"] = { icon = "", color = C.aqua, name = "Dart" },
        ["arb"] = { icon = "", color = C.aqua, name = "Arb" },
        ["freezed.dart"] = { icon = "", color = C.aqua, name = "FreezedDart" },
        ["g.dart"] = { icon = "", color = C.aqua, name = "GeneratedDart" },
        ["py"] = { icon = "", color = C.yellow, name = "Python" },
        ["pyi"] = { icon = "", color = C.orange, name = "PythonStub" },
        ["pyx"] = { icon = "", color = C.orange, name = "Cython" },
        ["toml"] = { icon = "", color = C.orange, name = "Toml" },
        ["cfg"] = { icon = "", color = C.ash, name = "Config" },
        ["ini"] = { icon = "", color = C.ash, name = "Ini" },
        ["lua"] = { icon = "", color = C.blue, name = "Lua" },
        ["html"] = { icon = "", color = C.red, name = "Html" },
        ["css"] = { icon = "", color = C.violet, name = "Css" },
        ["scss"] = { icon = "", color = C.violet, name = "Scss" },
        ["svg"] = { icon = "", color = C.green, name = "Svg" },
        ["dockerfile"] = { icon = "", color = C.aqua, name = "Dockerfile" },
      },
    },
  },

  -- Statusline: minimal, dragon-tinted modes on a true-black canvas
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      local function mode(accent)
        return {
          a = { bg = accent, fg = C.bg, gui = "bold" },
          b = { bg = C.black4, fg = accent },
          c = { bg = C.bg, fg = C.ash },
        }
      end
      local dragon = {
        normal = mode(C.blue),
        insert = mode(C.green),
        visual = mode(C.yellow),
        replace = mode(C.red),
        command = mode(C.aqua),
        inactive = {
          a = { bg = C.bg, fg = C.black6, gui = "bold" },
          b = { bg = C.bg, fg = C.black6 },
          c = { bg = C.bg, fg = C.black6 },
        },
      }

      opts.options = vim.tbl_deep_extend("force", opts.options or {}, {
        theme = dragon,
        component_separators = { left = "", right = "" },
        section_separators = { left = "", right = "" },
        globalstatus = true,
      })
    end,
  },

  -- Sober dashboard — quiet NEOVIM wordmark instead of the hacker banner
  {
    "folke/snacks.nvim",
    opts = {
      dashboard = {
        preset = {
          header = [[

     ██╗████████╗███╗   ██╗ ██████╗ ██╗   ██╗███████╗██╗     ██╗     ██╗███████╗
     ██║╚══██╔══╝████╗  ██║██╔═══██╗██║   ██║██╔════╝██║     ██║     ██║██╔════╝
     ██║   ██║   ██╔██╗ ██║██║   ██║██║   ██║█████╗  ██║     ██║     ██║███████╗
██   ██║   ██║   ██║╚██╗██║██║   ██║╚██╗ ██╔╝██╔══╝  ██║     ██║     ██║╚════██║
╚█████╔╝   ██║   ██║ ╚████║╚██████╔╝ ╚████╔╝ ███████╗███████╗███████╗██║███████║
 ╚════╝    ╚═╝   ╚═╝  ╚═══╝ ╚═════╝   ╚═══╝  ╚══════╝╚══════╝╚══════╝╚═╝╚══════╝
]],
        },
      },
    },
  },

  -- Bufferline on true black; selected buffer subtly raised
  {
    "akinsho/bufferline.nvim",
    opts = {
      options = {
        separator_style = "thin",
        indicator = { style = "underline" },
      },
      highlights = {
        fill = { bg = C.bg },
        background = { bg = C.bg, fg = C.black6 },
        buffer_visible = { bg = C.bg, fg = C.ash },
        buffer_selected = { bg = C.bg, fg = C.white, bold = true, italic = false },
        close_button = { bg = C.bg, fg = C.black6 },
        close_button_visible = { bg = C.bg, fg = C.ash },
        close_button_selected = { bg = C.bg, fg = C.red },
        separator = { bg = C.bg, fg = C.bg },
        separator_visible = { bg = C.bg, fg = C.bg },
        separator_selected = { bg = C.bg, fg = C.bg },
        indicator_visible = { bg = C.bg, fg = C.bg },
        indicator_selected = { bg = C.bg, fg = C.blue },
        modified = { bg = C.bg, fg = C.yellow },
        modified_visible = { bg = C.bg, fg = C.yellow },
        modified_selected = { bg = C.bg, fg = C.yellow },
        duplicate = { bg = C.bg, fg = C.black6, italic = true },
        duplicate_visible = { bg = C.bg, fg = C.ash, italic = true },
        duplicate_selected = { bg = C.bg, fg = C.gray, italic = true },
        error_selected = { bg = C.bg, fg = C.red, bold = true },
        warning_selected = { bg = C.bg, fg = C.yellow, bold = true },
        info_selected = { bg = C.bg, fg = C.blue },
        hint_selected = { bg = C.bg, fg = C.ash },
        pick = { bg = C.bg, fg = C.red, bold = true },
        pick_visible = { bg = C.bg, fg = C.red, bold = true },
        pick_selected = { bg = C.bg, fg = C.red, bold = true },
        numbers_selected = { bg = C.bg, fg = C.blue, bold = true },
      },
    },
  },

  -- Inline color swatches for CSS / Tailwind — catgoose fork (actively
  -- maintained successor to NvChad/nvim-colorizer; better Tailwind + LSP).
  {
    "catgoose/nvim-colorizer.lua",
    event = "BufReadPre",
    opts = {
      filetypes = {
        "css",
        "scss",
        "sass",
        "less",
        "html",
        "javascript",
        "typescript",
        "javascriptreact",
        "typescriptreact",
        "vue",
        "svelte",
        "lua",
      },
      user_default_options = {
        css = true,
        tailwind = "both", -- Tailwind class colors via name parser + LSP
        mode = "virtualtext",
        virtualtext = "■",
        virtualtext_inline = true,
      },
    },
    config = function(_, opts)
      require("colorizer").setup(opts)
    end,
  },

  -- Subtle window separator lines (dragon grey)
  {
    "nvim-zh/colorful-winsep.nvim",
    event = "WinNew",
    opts = {
      hi = {
        fg = C.black5,
        bg = C.bg,
      },
    },
  },

  -- Floating filename in the top-right corner of each window
  {
    "b0o/incline.nvim",
    event = "BufReadPre",
    opts = function()
      local devicons = require("nvim-web-devicons")
      return {
        window = {
          padding = 0,
          margin = { horizontal = 0, vertical = 0 },
        },
        hide = {
          cursorline = true,
        },
        highlight = {
          groups = {
            InclineNormal = { guibg = C.bg_alt, guifg = C.gray },
            InclineNormalNC = { guibg = C.bg, guifg = C.black6 },
          },
        },
        render = function(props)
          local filename = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ":t")
          if filename == "" then
            filename = "[No Name]"
          end
          local ft_icon, ft_color = devicons.get_icon_color(filename)
          local modified = vim.bo[props.buf].modified
          return {
            ft_icon and { " ", ft_icon, " ", guifg = ft_color } or "",
            " ",
            { filename, gui = modified and "bold,italic" or "bold" },
            modified and { " ●", guifg = C.yellow } or "",
            " ",
          }
        end,
      }
    end,
  },

  -- Inline motion hints (great for muscle memory; toggle off when ready)
  {
    "tris203/precognition.nvim",
    cmd = { "Precognition" },
    keys = {
      { "<leader>up", "<cmd>Precognition toggle<cr>", desc = "Toggle Precognition" },
    },
    opts = {
      startVisible = false,
      showBlankVirtLine = true,
    },
  },
}
