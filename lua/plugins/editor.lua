return {
  -- Snacks explorer: show dotfiles and gitignored files by default (toggle with H / I inside it)
  {
    "snacks.nvim",
    opts = {
      picker = {
        sources = {
          explorer = {
            hidden = true,
            ignored = true,
          },
        },
      },
    },
  },

  -- Oil: edit directories like buffers. Snacks keeps handling `nvim <dir>`.
  {
    "stevearc/oil.nvim",
    lazy = false,
    dependencies = { "nvim-mini/mini.icons" },
    keys = {
      { "-", "<cmd>Oil<cr>", desc = "Open Parent Directory (Oil)" },
      {
        "<leader>fo",
        function()
          require("oil").open(vim.fn.getcwd())
        end,
        desc = "Oil (cwd)",
      },
    },
    ---@module 'oil'
    ---@type oil.SetupOpts
    opts = {
      default_file_explorer = false,
      delete_to_trash = true,
      skip_confirm_for_simple_edits = true,
      watch_for_changes = true,
      view_options = {
        show_hidden = true,
        is_always_hidden = function(name)
          return name == ".." or name == ".git" or name == ".DS_Store"
        end,
      },
      float = {
        padding = 2,
        max_width = 0.6,
        max_height = 0.7,
        border = "rounded",
      },
      keymaps = {
        ["q"] = { "actions.close", mode = "n" },
        ["<C-h>"] = false, -- keep window navigation
        ["<C-l>"] = false,
        ["R"] = "actions.refresh",
      },
      win_options = {
        -- Compact column: both oil-git-status signs packed into 2 cells
        -- (index + working tree, like `git status -s`), then the line number.
        -- LazyVim's statuscolumn would show only one of the two signs.
        signcolumn = "yes:1", -- oil-git-status wants yes/auto; signs are drawn by statuscolumn below
        statuscolumn = "%!v:lua.OilGitStatusColumn()",
      },
    },
  },
  {
    "refractalize/oil-git-status.nvim",
    dependencies = { "stevearc/oil.nvim" },
    opts = { show_ignored = false },
    init = function()
      local ns = vim.api.nvim_create_namespace("oil-git-status")
      function _G.OilGitStatusColumn()
        local win = vim.g.statusline_winid
        local buf = vim.api.nvim_win_get_buf(win)
        local lnum = vim.v.lnum
        local git = "  "
        if vim.v.virtnum == 0 then
          local marks = vim.api.nvim_buf_get_extmarks(buf, ns, { lnum - 1, 0 }, { lnum - 1, -1 }, { details = true })
          -- index sign has priority 2, working-tree sign priority 1
          table.sort(marks, function(a, b)
            return (a[4].priority or 0) > (b[4].priority or 0)
          end)
          if #marks > 0 then
            git = ""
            for _, m in ipairs(marks) do
              local text = vim.trim(m[4].sign_text or "")
              git = git .. "%#" .. (m[4].sign_hl_group or "SignColumn") .. "#" .. (text == "" and " " or text)
            end
            git = git .. "%*"
          end
        end
        local num = ""
        if vim.wo[win].number or vim.wo[win].relativenumber then
          local rel = vim.v.relnum
          num = vim.v.virtnum ~= 0 and "" or tostring((vim.wo[win].relativenumber and rel ~= 0) and rel or lnum)
        end
        return git .. " %=" .. num .. " "
      end
    end,
  },
}
