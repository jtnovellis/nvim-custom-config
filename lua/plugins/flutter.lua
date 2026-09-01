return {
  -- Flutter tools — hot reload, device picker, devtools, outline
  {
    "akinsho/flutter-tools.nvim",
    ft = "dart",
    -- No dressing.nvim: it is archived, and LazyVim already routes
    -- vim.ui.select / vim.ui.input through snacks.nvim.
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      ui = {
        border = "rounded",
        notification_style = "native",
      },
      decorations = {
        statusline = {
          app_version = true,
          device = true,
        },
      },
      widget_guides = {
        enabled = true,
      },
      closing_tags = {
        enabled = true,
        highlight = "Comment",
        prefix = "// ",
      },
      lsp = {
        -- `lsp.color` is deprecated by flutter-tools on Neovim 0.12+ and warns
        -- on every dart session. Document colours are enabled natively in the
        -- `config` below via vim.lsp.document_color instead.
        settings = {
          showTodos = true,
          completeFunctionCalls = true,
          renameFilesWithClasses = "prompt",
          enableSnippets = true,
          updateImportsOnRename = true,
          enableSdkFormatter = true,
        },
      },
      debugger = {
        enabled = true,
        run_via_dap = true,
        exception_breakpoints = {},
      },
      dev_log = {
        enabled = true,
        open_cmd = "tabedit",
      },
      dev_tools = {
        autostart = false,
        auto_open_browser = true,
      },
    },
    config = function(_, opts)
      require("flutter-tools").setup(opts)
      -- Native replacement for the removed `lsp.color` block: render resolved
      -- Color(...) literals as a "■" swatch. A string `style` is used verbatim
      -- as the virtual text.
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("flutter_document_color", { clear = true }),
        callback = function(args)
          if vim.bo[args.buf].filetype == "dart" then
            vim.lsp.document_color.enable(true, { bufnr = args.buf }, { style = "■" })
          end
        end,
      })
    end,
    keys = {
      { "<leader>Fl", "<cmd>FlutterLogClear<cr>", desc = "Flutter Log Clear" },
      { "<leader>Fc", "<cmd>FlutterCopyProfilerUrl<cr>", desc = "Flutter Copy Profiler URL" },

      -- Run & Reload
      { "<leader>Fr", "<cmd>FlutterRun<cr>", desc = "Flutter Run" },
      { "<leader>Fq", "<cmd>FlutterQuit<cr>", desc = "Flutter Quit" },
      { "<leader>FR", "<cmd>FlutterRestart<cr>", desc = "Flutter Restart" },
      { "<leader>Fh", "<cmd>FlutterReload<cr>", desc = "Flutter Hot Reload" },

      -- Devices & Emulators
      { "<leader>Fd", "<cmd>FlutterDevices<cr>", desc = "Flutter Devices" },
      { "<leader>Fe", "<cmd>FlutterEmulators<cr>", desc = "Flutter Emulators" },

      -- Dev Tools
      { "<leader>Ft", "<cmd>FlutterDevTools<cr>", desc = "Flutter DevTools" },
      { "<leader>FT", "<cmd>FlutterDevToolsActivate<cr>", desc = "Flutter DevTools Activate" },

      -- UI
      { "<leader>Fo", "<cmd>FlutterOutlineToggle<cr>", desc = "Flutter Outline Toggle" },

      -- Pub
      { "<leader>Fp", "<cmd>FlutterPubGet<cr>", desc = "Flutter Pub Get" },
      { "<leader>FP", "<cmd>FlutterPubUpgrade<cr>", desc = "Flutter Pub Upgrade" },
    },
  },

  -- Disable the default dartls from LazyVim extra (flutter-tools manages its own LSP)
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        dartls = {
          enabled = false,
        },
      },
    },
  },

  -- Dart/Flutter snippets
  {
    "Nash0x7E2/awesome-flutter-snippets",
    ft = "dart",
  },

  -- Pubspec assist — manage pub dependencies
  {
    "akinsho/pubspec-assist.nvim",
    ft = "yaml",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {},
    keys = {
      { "<leader>Fa", "<cmd>PubspecAssistAddPackage<cr>", desc = "Add Pub Package" },
      { "<leader>FA", "<cmd>PubspecAssistAddDevPackage<cr>", desc = "Add Pub Dev Package" },
    },
  },
}
