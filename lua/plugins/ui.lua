return {
  -- File icons with One Dark Pro colors
  {
    "nvim-tree/nvim-web-devicons",
    opts = {
      color_icons = true,
      default = true,
      override_by_extension = {
        ["ts"]   = { icon = "", color = "#4aa5f0", name = "TypeScript" },
        ["tsx"]  = { icon = "", color = "#4aa5f0", name = "TypeScriptReact" },
        ["js"]   = { icon = "", color = "#e5c07b", name = "JavaScript" },
        ["jsx"]  = { icon = "", color = "#e5c07b", name = "JavaScriptReact" },
        ["json"] = { icon = "", color = "#d19a66", name = "Json" },
        ["md"]   = { icon = "", color = "#4aa5f0", name = "Markdown" },
        ["yml"]  = { icon = "", color = "#ef596f", name = "Yaml" },
        ["yaml"] = { icon = "", color = "#ef596f", name = "Yaml" },
        ["prisma"] = { icon = "", color = "#d55fde", name = "Prisma" },
        ["env"]  = { icon = "", color = "#ef596f", name = "Env" },
        [".env"] = { icon = "", color = "#ef596f", name = "Env" },
        ["lock"] = { icon = "", color = "#ef596f", name = "Lock" },
        ["log"]  = { icon = "", color = "#89ca78", name = "Log" },
        ["dart"] = { icon = "", color = "#2bbac5", name = "Dart" },
        ["arb"]  = { icon = "", color = "#2bbac5", name = "Arb" },
        ["freezed.dart"] = { icon = "", color = "#2bbac5", name = "FreezedDart" },
        ["g.dart"] = { icon = "", color = "#2bbac5", name = "GeneratedDart" },
        ["py"]   = { icon = "", color = "#e5c07b", name = "Python" },
        ["pyi"]  = { icon = "", color = "#d19a66", name = "PythonStub" },
        ["pyx"]  = { icon = "", color = "#d19a66", name = "Cython" },
        ["toml"] = { icon = "", color = "#d19a66", name = "Toml" },
        ["cfg"]  = { icon = "", color = "#5c6370", name = "Config" },
        ["ini"]  = { icon = "", color = "#5c6370", name = "Ini" },
        ["lua"]  = { icon = "", color = "#4aa5f0", name = "Lua" },
        ["html"] = { icon = "", color = "#ef596f", name = "Html" },
        ["css"]  = { icon = "", color = "#d55fde", name = "Css" },
        ["scss"] = { icon = "", color = "#d55fde", name = "Scss" },
        ["svg"]  = { icon = "", color = "#89ca78", name = "Svg" },
        ["dockerfile"] = { icon = "", color = "#2bbac5", name = "Dockerfile" },
      },
    },
  },

  -- One Dark Pro statusline on ultra-dark background
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      local onedark = {
        normal = {
          a = { bg = "#d55fde", fg = "#08080d", gui = "bold" },
          b = { bg = "#14141c", fg = "#d55fde" },
          c = { bg = "#040408", fg = "#5c6370" },
        },
        insert = {
          a = { bg = "#4aa5f0", fg = "#08080d", gui = "bold" },
          b = { bg = "#0a1020", fg = "#4aa5f0" },
          c = { bg = "#040408", fg = "#5c6370" },
        },
        visual = {
          a = { bg = "#2bbac5", fg = "#08080d", gui = "bold" },
          b = { bg = "#0a1418", fg = "#2bbac5" },
          c = { bg = "#040408", fg = "#5c6370" },
        },
        replace = {
          a = { bg = "#ef596f", fg = "#08080d", gui = "bold" },
          b = { bg = "#1a0a10", fg = "#ef596f" },
          c = { bg = "#040408", fg = "#5c6370" },
        },
        command = {
          a = { bg = "#e5c07b", fg = "#08080d", gui = "bold" },
          b = { bg = "#1a1a0a", fg = "#e5c07b" },
          c = { bg = "#040408", fg = "#5c6370" },
        },
        inactive = {
          a = { bg = "#040408", fg = "#3b3f4c", gui = "bold" },
          b = { bg = "#040408", fg = "#3b3f4c" },
          c = { bg = "#040408", fg = "#3b3f4c" },
        },
      }

      opts.options = vim.tbl_deep_extend("force", opts.options or {}, {
        theme = onedark,
        component_separators = { left = "", right = "" },
        section_separators = { left = "", right = "" },
        globalstatus = true,
      })
    end,
  },

  -- Dashboard
  {
    "folke/snacks.nvim",
    opts = {
      dashboard = {
        preset = {
          header = [[

    > SYSTEM BREACH DETECTED . . . . . . . . . . . . . . . [OK]
    > LOADING KERNEL MODULES . . . . . . . . . . . . . . . [OK]
    > INITIALIZING NEURAL INTERFACE  . . . . . . . . . . . [OK]

       ██╗████████╗███╗   ██╗ ██████╗ ██╗   ██╗███████╗██╗     ██╗     ██╗███████╗
       ██║╚══██╔══╝████╗  ██║██╔═══██╗██║   ██║██╔════╝██║     ██║     ██║██╔════╝
       ██║   ██║   ██╔██╗ ██║██║   ██║██║   ██║█████╗  ██║     ██║     ██║███████╗
  ██   ██║   ██║   ██║╚██╗██║██║   ██║╚██╗ ██╔╝██╔══╝  ██║     ██║     ██║╚════██║
  ╚█████╔╝   ██║   ██║ ╚████║╚██████╔╝ ╚████╔╝ ███████╗███████╗███████╗██║███████║
   ╚════╝    ╚═╝   ╚═╝  ╚═══╝ ╚═════╝   ╚═══╝  ╚══════╝╚══════╝╚══════╝╚═╝╚══════╝

    > ACCESS GRANTED — root@mainframe
    > SESSION ACTIVE . . . . . . . . . . . . . . . . . . [READY]

    ─────────────────────────────────────────────────────────────────────────────
    0x4A 0x54 0x4E  ───  0x48 0x41 0x43 0x4B  ───  0x4D 0x4F 0x44 0x45]],
        },
      },
    },
  },

  -- Bufferline on ultra-dark background
  {
    "akinsho/bufferline.nvim",
    opts = {
      highlights = {
        fill                 = { bg = "#040408" },
        background           = { bg = "#040408", fg = "#5c6370" },
        buffer_visible       = { bg = "#040408", fg = "#7f848e" },
        buffer_selected      = { bg = "#08080d", fg = "#abb2bf", bold = true, italic = false },
        close_button         = { bg = "#040408", fg = "#5c6370" },
        close_button_visible = { bg = "#040408", fg = "#7f848e" },
        close_button_selected = { bg = "#08080d", fg = "#ef596f" },
        tab                  = { bg = "#040408", fg = "#5c6370" },
        tab_selected         = { bg = "#d55fde", fg = "#08080d", bold = true },
        tab_separator        = { bg = "#040408", fg = "#040408" },
        tab_separator_selected = { bg = "#d55fde", fg = "#d55fde" },
        tab_close            = { bg = "#040408", fg = "#ef596f" },
        separator            = { bg = "#040408", fg = "#040408" },
        separator_visible    = { bg = "#040408", fg = "#040408" },
        separator_selected   = { bg = "#08080d", fg = "#3b3f4c" },
        indicator_visible    = { bg = "#040408", fg = "#3b3f4c" },
        indicator_selected   = { bg = "#08080d", fg = "#d55fde" },
        modified             = { bg = "#040408", fg = "#e5c07b" },
        modified_visible     = { bg = "#040408", fg = "#e5c07b" },
        modified_selected    = { bg = "#08080d", fg = "#e5c07b" },
        duplicate            = { bg = "#040408", fg = "#3b3f4c", italic = true },
        duplicate_visible    = { bg = "#040408", fg = "#5c6370", italic = true },
        duplicate_selected   = { bg = "#08080d", fg = "#7f848e", italic = true },
        diagnostic           = { bg = "#040408", fg = "#5c6370" },
        diagnostic_visible   = { bg = "#040408", fg = "#5c6370" },
        diagnostic_selected  = { bg = "#08080d", fg = "#4aa5f0" },
        error                = { bg = "#040408", fg = "#5c6370" },
        error_visible        = { bg = "#040408", fg = "#7f848e" },
        error_selected       = { bg = "#08080d", fg = "#ef596f", bold = true },
        error_diagnostic     = { bg = "#040408", fg = "#5c6370" },
        error_diagnostic_visible  = { bg = "#040408", fg = "#7f848e" },
        error_diagnostic_selected = { bg = "#08080d", fg = "#ef596f" },
        warning              = { bg = "#040408", fg = "#5c6370" },
        warning_visible      = { bg = "#040408", fg = "#7f848e" },
        warning_selected     = { bg = "#08080d", fg = "#e5c07b", bold = true },
        warning_diagnostic   = { bg = "#040408", fg = "#5c6370" },
        warning_diagnostic_visible  = { bg = "#040408", fg = "#7f848e" },
        warning_diagnostic_selected = { bg = "#08080d", fg = "#e5c07b" },
        hint                 = { bg = "#040408", fg = "#5c6370" },
        hint_visible         = { bg = "#040408", fg = "#5c6370" },
        hint_selected        = { bg = "#08080d", fg = "#5c6370" },
        info                 = { bg = "#040408", fg = "#5c6370" },
        info_visible         = { bg = "#040408", fg = "#5c6370" },
        info_selected        = { bg = "#08080d", fg = "#4aa5f0" },
        pick                 = { bg = "#040408", fg = "#d55fde", bold = true },
        pick_visible         = { bg = "#040408", fg = "#d55fde", bold = true },
        pick_selected        = { bg = "#08080d", fg = "#d55fde", bold = true },
        numbers              = { bg = "#040408", fg = "#5c6370" },
        numbers_visible      = { bg = "#040408", fg = "#7f848e" },
        numbers_selected     = { bg = "#08080d", fg = "#4aa5f0", bold = true },
      },
    },
  },

  -- Colorizer for CSS/Tailwind colors inline
  {
    "NvChad/nvim-colorizer.lua",
    event = "BufReadPost",
    opts = {
      filetypes = { "css", "scss", "html", "javascript", "typescript", "javascriptreact", "typescriptreact", "lua" },
      user_default_options = {
        css = true,
        tailwind = true,
        mode = "virtualtext",
        virtualtext = "■",
      },
    },
  },

  -- Smooth scrolling
  {
    "karb94/neoscroll.nvim",
    event = "VeryLazy",
    opts = {
      mappings = { "<C-u>", "<C-d>", "<C-b>", "<C-f>", "zt", "zz", "zb" },
      hide_cursor = true,
      respect_scrolloff = true,
    },
  },

  -- Subtle window separator lines
  {
    "nvim-zh/colorful-winsep.nvim",
    event = "WinNew",
    opts = {
      hi = {
        fg = "#3b3f4c",
      },
    },
  },
}
