-- Catppuccin palette key per git status code, used for both the index (staged)
-- and working-tree sign columns. The index column is drawn bold so staged and
-- unstaged changes stay distinguishable at a glance.
local git_status_colors = {
  Added = "green",
  Copied = "sky",
  Deleted = "red",
  Ignored = "overlay0",
  Modified = "yellow",
  Renamed = "blue",
  TypeChanged = "flamingo",
  Unmerged = "peach",
  Unmodified = "overlay0",
  Untracked = "teal",
}

-- oil-git-status links every status code to two generic groups by default, so
-- everything renders in the same two colours. Re-point each group at a real
-- palette colour instead. Must re-run on ColorScheme: loading a scheme clears
-- all highlights.
local function set_git_status_highlights()
  local ok, palette = pcall(function()
    return require("catppuccin.palettes").get_palette()
  end)
  if not ok or type(palette) ~= "table" then
    return
  end

  for suffix, color in pairs(git_status_colors) do
    local fg = palette[color]
    local bold = suffix == "Unmerged"
    vim.api.nvim_set_hl(0, "OilGitStatusIndex" .. suffix, { fg = fg, bold = true })
    vim.api.nvim_set_hl(0, "OilGitStatusWorkingTree" .. suffix, { fg = fg, bold = bold })
  end
end

local function is_oil_buffer(buf)
  return vim.api.nvim_buf_is_valid(buf) and vim.api.nvim_buf_get_name(buf):find("^oil://") ~= nil
end

-- Re-run `git status` for one oil buffer and redraw its signs.
local function refresh_git_status(buf)
  buf = buf or vim.api.nvim_get_current_buf()
  if not is_oil_buffer(buf) or not vim.b[buf].oil_ready then
    return false
  end
  local ok, oil_git_status = pcall(require, "oil-git-status")
  if not ok then
    return false
  end
  oil_git_status.refresh_buffer(buf)
  return true
end

local function refresh_all_git_status()
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_loaded(buf) then
      refresh_git_status(buf)
    end
  end
end

return {
  {
    "stevearc/oil.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    cmd = "Oil",
    keys = {
      { "-", "<cmd>Oil<cr>", desc = "Open Parent Directory (Oil)" },
      { "<leader>fo", "<cmd>Oil --float<cr>", desc = "Open Oil (Float)" },
    },
    opts = {
      default_file_explorer = true,
      columns = {
        "icon",
        "permissions",
        "size",
        "mtime",
      },
      view_options = {
        show_hidden = true,
        natural_order = true,
      },
      win_options = {
        signcolumn = "yes:2",
      },
      float = {
        padding = 2,
        max_width = 120,
        max_height = 40,
        border = "rounded",
      },
      keymaps = {
        ["g?"] = "actions.show_help",
        ["<CR>"] = "actions.select",
        ["<C-v>"] = "actions.select_vsplit",
        ["<C-s>"] = "actions.select_split",
        ["<C-t>"] = "actions.select_tab",
        ["<C-p>"] = "actions.preview",
        ["<C-l>"] = "actions.refresh",
        ["q"] = "actions.close",
        ["-"] = "actions.parent",
        ["_"] = "actions.open_cwd",
        ["`"] = "actions.cd",
        ["~"] = "actions.tcd",
        ["gs"] = "actions.change_sort",
        ["gx"] = "actions.open_external",
        ["g."] = "actions.toggle_hidden",
        ["g\\"] = "actions.toggle_trash",
        ["gS"] = {
          mode = "n",
          desc = "Refresh Git Status",
          callback = function()
            refresh_git_status()
          end,
        },
      },
      use_default_keymaps = false,
    },
  },

  -- Git status (index + working tree) shown as sign columns in Oil
  {
    "refractalize/oil-git-status.nvim",
    dependencies = { "stevearc/oil.nvim" },
    opts = {
      show_ignored = true,
      -- Symbols default to the raw `git status --short` letters. Keep the
      -- letters for the rare codes (they're unambiguous) and use glyphs for
      -- the ones seen every day.
      symbols = {
        index = {
          ["!"] = "·", -- ignored
          ["?"] = "?", -- untracked
          ["A"] = "+", -- added
          ["C"] = "C", -- copied
          ["D"] = "-", -- deleted
          ["M"] = "~", -- modified
          ["R"] = "R", -- renamed
          ["T"] = "T", -- type changed
          ["U"] = "!", -- unmerged (conflict)
          [" "] = " ",
        },
        working_tree = {
          ["!"] = "·",
          ["?"] = "?",
          ["A"] = "+",
          ["C"] = "C",
          ["D"] = "-",
          ["M"] = "~",
          ["R"] = "R",
          ["T"] = "T",
          ["U"] = "!",
          [" "] = " ",
        },
      },
    },
    config = function(_, opts)
      require("oil-git-status").setup(opts)
      set_git_status_highlights()

      local group = vim.api.nvim_create_augroup("oil_git_status_user", { clear = true })

      vim.api.nvim_create_autocmd("ColorScheme", {
        group = group,
        callback = set_git_status_highlights,
      })

      -- The plugin only refreshes on OilEnter (first render) and after an oil
      -- mutation, so a buffer revisited after staging/committing elsewhere goes
      -- stale. Re-run on re-entry, on regaining focus (git ran in another
      -- terminal), and on git events from neogit/gitsigns.
      vim.api.nvim_create_autocmd("BufEnter", {
        group = group,
        callback = function(args)
          if is_oil_buffer(args.buf) then
            refresh_git_status(args.buf)
          end
        end,
      })

      vim.api.nvim_create_autocmd("FocusGained", {
        group = group,
        callback = function()
          vim.schedule(refresh_all_git_status)
        end,
      })

      vim.api.nvim_create_autocmd("User", {
        group = group,
        pattern = {
          "NeogitStatusRefreshed",
          "NeogitPushComplete",
          "NeogitPullComplete",
          "NeogitFetchComplete",
          "NeogitBranchCheckout",
          "NeogitReset",
          "NeogitStash",
          "GitSignsChanged",
        },
        callback = function()
          vim.schedule(refresh_all_git_status)
        end,
      })

      vim.api.nvim_create_user_command("OilGitRefresh", function()
        refresh_all_git_status()
      end, { desc = "Refresh Oil git status signs" })
    end,
  },

  -- LazyVim renders the gutter through snacks.statuscolumn, which keeps only the
  -- FIRST sign per type and reserves its right slot for fold/git-typed signs.
  -- oil-git-status emits two signs of the same type, so the index sign wins the
  -- left slot and the working-tree sign is silently dropped -- and since the
  -- index sign is a blank space for unstaged changes, the gutter renders empty.
  -- Typing the working-tree signs as "git" sends them to the right slot, which
  -- restores the intended two-column layout (index left, working tree right).
  {
    "folke/snacks.nvim",
    opts = {
      statuscolumn = {
        git = { patterns = { "GitSign", "MiniDiffSign", "OilGitStatusWorkingTree" } },
      },
    },
  },

  -- Disable neo-tree since we're using Oil
  {
    "nvim-neo-tree/neo-tree.nvim",
    enabled = false,
  },
}
