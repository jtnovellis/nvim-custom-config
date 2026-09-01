return {
  -- Auto close/rename HTML/JSX tags
  {
    "windwp/nvim-ts-autotag",
    event = "InsertEnter",
    opts = {},
  },

  -- Package info for package.json
  {
    "vuki656/package-info.nvim",
    dependencies = { "MunifTanjim/nui.nvim" },
    event = "BufRead package.json",
    opts = {},
    keys = {
      { "<leader>cps", function() require("package-info").show() end, desc = "Show Package Versions" },
      { "<leader>cpu", function() require("package-info").update() end, desc = "Update Package" },
      { "<leader>cpd", function() require("package-info").delete() end, desc = "Delete Package" },
      { "<leader>cpi", function() require("package-info").install() end, desc = "Install Package" },
      { "<leader>cpc", function() require("package-info").change_version() end, desc = "Change Package Version" },
    },
  },

  -- Surround: add/change/delete surrounding pairs
  {
    "nvim-mini/mini.surround",
    event = "VeryLazy",
    opts = {
      mappings = {
        add = "gsa",
        delete = "gsd",
        find = "gsf",
        find_left = "gsF",
        highlight = "gsh",
        replace = "gsr",
        update_n_lines = "gsn",
      },
    },
  },

  -- Better quickfix window with preview
  {
    "kevinhwang91/nvim-bqf",
    ft = "qf",
    opts = {
      preview = {
        winblend = 0,
        border = "rounded",
      },
    },
  },

  -- Project-wide diagnostics panel
  {
    "folke/trouble.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    cmd = "Trouble",
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics (Trouble)" },
      { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer Diagnostics (Trouble)" },
      { "<leader>xs", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "Symbols (Trouble)" },
      { "<leader>xl", "<cmd>Trouble lsp toggle focus=false win.position=right<cr>", desc = "LSP (Trouble)" },
      { "<leader>xL", "<cmd>Trouble loclist toggle<cr>", desc = "Location List (Trouble)" },
      { "<leader>xq", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix (Trouble)" },
    },
    opts = {},
  },

  -- Highlight and search TODO/FIXME/HACK comments
  {
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    event = "BufReadPost",
    keys = {
      { "<leader>st", function() Snacks.picker.todo_comments() end, desc = "Search TODOs" },
      { "<leader>xt", "<cmd>Trouble todo toggle<cr>", desc = "TODOs (Trouble)" },
      { "]t", function() require("todo-comments").jump_next() end, desc = "Next TODO" },
      { "[t", function() require("todo-comments").jump_prev() end, desc = "Prev TODO" },
    },
    opts = {},
  },

  -- Session persistence per project
  {
    "folke/persistence.nvim",
    event = "BufReadPre",
    keys = {
      { "<leader>qs", function() require("persistence").load() end, desc = "Restore Session" },
      { "<leader>ql", function() require("persistence").load({ last = true }) end, desc = "Restore Last Session" },
      { "<leader>qd", function() require("persistence").stop() end, desc = "Don't Save Session" },
    },
    opts = {},
  },

  -- Multi-cursor editing using Neovim's modern API
  {
    "jake-stewart/multicursor.nvim",
    branch = "1.0",
    event = "VeryLazy",
    keys = {
      { "<leader>m", mode = { "n", "v" }, function() require("multicursor-nvim").matchAddCursor() end, desc = "Add Cursor on Word" },
      { "<C-Down>",  mode = { "n", "v" }, function() require("multicursor-nvim").lineAddCursor(1) end, desc = "Add Cursor Below" },
      { "<C-Up>",    mode = { "n", "v" }, function() require("multicursor-nvim").lineAddCursor(-1) end, desc = "Add Cursor Above" },
      { "<leader>M", mode = { "n", "v" }, function() require("multicursor-nvim").matchAllAddCursors() end, desc = "Add Cursors to All Matches" },
      { "<C-LeftMouse>", mode = "n",      function() require("multicursor-nvim").handleMouse() end,    desc = "Mouse Add Cursor" },
      -- This shadows LazyVim's global <esc> in normal mode, so the fallback
      -- branch has to reproduce it (clear hlsearch + stop any snippet) --
      -- otherwise <esc> silently stops clearing search highlighting.
      { "<esc>", mode = "n", function()
          local mc = require("multicursor-nvim")
          if not mc.cursorsEnabled() then
            mc.enableCursors()
          elseif mc.hasCursors() then
            mc.clearCursors()
          else
            vim.cmd("noh")
            LazyVim.cmp.actions.snippet_stop()
          end
        end, desc = "Clear Cursors / Escape and Clear hlsearch" },
    },
    config = function()
      require("multicursor-nvim").setup()
    end,
  },

  -- Refactoring: extract function/var, inline, debug prints
  {
    "ThePrimeagen/refactoring.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
    keys = {
      { "<leader>re", mode = "x", function() require("refactoring").refactor("Extract Function") end, desc = "Extract Function" },
      { "<leader>rf", mode = "x", function() require("refactoring").refactor("Extract Function To File") end, desc = "Extract Function To File" },
      { "<leader>rv", mode = "x", function() require("refactoring").refactor("Extract Variable") end, desc = "Extract Variable" },
      { "<leader>rI", mode = "n", function() require("refactoring").refactor("Inline Function") end, desc = "Inline Function" },
      { "<leader>ri", mode = { "n", "x" }, function() require("refactoring").refactor("Inline Variable") end, desc = "Inline Variable" },
      { "<leader>rb", mode = "n", function() require("refactoring").refactor("Extract Block") end, desc = "Extract Block" },
      { "<leader>rB", mode = "n", function() require("refactoring").refactor("Extract Block To File") end, desc = "Extract Block To File" },
      { "<leader>rs", mode = "n", function() require("refactoring").select_refactor() end, desc = "Select Refactor" },
      { "<leader>rp", mode = "n", function() require("refactoring").debug.printf({ below = false }) end, desc = "Debug Print" },
      { "<leader>rP", mode = { "n", "x" }, function() require("refactoring").debug.print_var() end, desc = "Debug Print Variable" },
      { "<leader>rc", mode = "n", function() require("refactoring").debug.cleanup({}) end, desc = "Debug Cleanup" },
    },
    opts = {},
  },

  -- 30+ extra text objects: value, key, subword, number, chain, indent, URL…
  -- Keep the defaults, but disable the few that duplicate mini.ai (brackets /
  -- quotes / argument) or collide with its `g` buffer object, so the three
  -- text-object providers (mini.ai, treesitter-textobjects, this) never fight
  -- over the same a/i keys. Unique objects (av/iv value, ak/ik key, aS subword,
  -- an number, am chain-member, ii/ai indent, L url, ! diagnostic) stay put.
  {
    "chrisgrieser/nvim-various-textobjs",
    event = "VeryLazy",
    opts = {
      keymaps = {
        useDefaults = true,
        disabledDefaults = {
          "ao", "io", -- anyBracket            -> mini.ai brackets ( ) [ ] { } b
          "aq", "iq", -- anyQuote              -> mini.ai quotes " ' ` q
          "a,", "i,", -- argument              -> mini.ai argument a
          "ag", "ig", -- greedyOuterIndentation -> collides w/ mini.ai buffer g
        },
      },
    },
  },

  -- Modern code folding with LSP/Treesitter providers.
  -- Kept over Neovim 0.12's native `vim.lsp.foldexpr` / LazyVim's treesitter
  -- foldexpr because ufo adds real UX on top: fold-peek on `K` (see
  -- config/keymaps.lua) and the "···  N lines" fold text below. To go native
  -- instead, remove this spec and set `vim.o.foldexpr = "v:lua.vim.lsp.foldexpr"`.
  {
    "kevinhwang91/nvim-ufo",
    dependencies = {
      "kevinhwang91/promise-async",
      "neovim/nvim-lspconfig",
    },
    event = "BufReadPost",
    init = function()
      vim.o.foldcolumn = "1"
      vim.o.foldlevel = 99
      vim.o.foldlevelstart = 99
      vim.o.foldenable = true
    end,
    keys = {
      { "zR", function() require("ufo").openAllFolds() end, desc = "Open All Folds" },
      { "zM", function() require("ufo").closeAllFolds() end, desc = "Close All Folds" },
      { "zr", function() require("ufo").openFoldsExceptKinds() end, desc = "Open Folds Except Kinds" },
      { "zm", function() require("ufo").closeFoldsWith() end, desc = "Close Folds With" },
    },
    opts = {
      provider_selector = function(_, filetype, _)
        local lsp_filetypes = {
          "typescript", "typescriptreact", "javascript", "javascriptreact",
          "python", "lua", "dart", "json", "yaml", "html", "css",
        }
        for _, ft in ipairs(lsp_filetypes) do
          if filetype == ft then
            return { "lsp", "indent" }
          end
        end
        return { "treesitter", "indent" }
      end,
      fold_virt_text_handler = function(virtText, lnum, endLnum, width, truncate)
        local newVirtText = {}
        local suffix = ("  %d lines "):format(endLnum - lnum)
        local sufWidth = vim.fn.strdisplaywidth(suffix)
        local targetWidth = width - sufWidth
        local curWidth = 0
        for _, chunk in ipairs(virtText) do
          local chunkText = chunk[1]
          local chunkWidth = vim.fn.strdisplaywidth(chunkText)
          if targetWidth > curWidth + chunkWidth then
            table.insert(newVirtText, chunk)
          else
            chunkText = truncate(chunkText, targetWidth - curWidth)
            local hlGroup = chunk[2]
            table.insert(newVirtText, { chunkText, hlGroup })
            chunkWidth = vim.fn.strdisplaywidth(chunkText)
            if curWidth + chunkWidth < targetWidth then
              suffix = suffix .. (" "):rep(targetWidth - curWidth - chunkWidth)
            end
            break
          end
          curWidth = curWidth + chunkWidth
        end
        table.insert(newVirtText, { suffix, "UfoFoldedEllipsis" })
        return newVirtText
      end,
    },
  },

  -- Translate cryptic TypeScript compiler errors into plain English inline
  {
    "dmmulroy/ts-error-translator.nvim",
    ft = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
    opts = {},
  },
}
