return {
  -- Modern file icons with color
  {
    "nvim-tree/nvim-web-devicons",
    opts = {
      color_icons = true,
      default = true,
    },
  },

  -- Statusline themed via catppuccin's built-in lualine theme
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      opts.options = vim.tbl_deep_extend("force", opts.options or {}, {
        theme = require("lualine.themes.catppuccin-mocha"),
        component_separators = { left = "", right = "" },
        section_separators = { left = "", right = "" },
        globalstatus = true,
      })
    end,
  },

  -- Dashboard header: JTNOVELLIS wordmark instead of LazyVim's default banner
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

  -- Bufferline themed via catppuccin's own bufferline integration
  {
    "akinsho/bufferline.nvim",
    -- Set highlights through `opts`, not `config`. LazyVim's own `config` also
    -- installs a BufAdd/BufDelete autocmd that repairs the bufferline after a
    -- session restore (persistence.nvim); overriding `config` threw that away.
    opts = function(_, opts)
      opts.options = vim.tbl_deep_extend("force", opts.options or {}, {
        separator_style = "thin",
        indicator = { style = "underline" },
        -- The single-buffer sweep in config/autocmds.lua keeps the list at one,
        -- so the tab bar would be a permanent one-entry strip. Hide it at that
        -- count and let it come back on its own whenever a second buffer
        -- survives the sweep (an unsaved file, a split, another tabpage).
        always_show_bufferline = false,
      })
      opts.highlights = require("catppuccin.special.bufferline").get_theme()
    end,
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

  -- Window separator lines — colored via catppuccin's colorful_winsep integration
  {
    "nvim-zh/colorful-winsep.nvim",
    event = "WinNew",
    opts = {},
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
            modified and " ●" or "",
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
