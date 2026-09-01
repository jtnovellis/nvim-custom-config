return {
  {
    "NeogitOrg/neogit",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "sindrets/diffview.nvim",
    },
    cmd = "Neogit",
    keys = {
      { "<leader>gn", "<cmd>Neogit<cr>", desc = "Neogit" },
    },
    opts = {
      integrations = {
        diffview = true,
      },
    },
  },

  -- Inline git decorations: blame, hunk preview, signs
  {
    "lewis6991/gitsigns.nvim",
    event = "BufReadPre",
    opts = {
      signs = {
        add          = { text = "▎" },
        change       = { text = "▎" },
        delete       = { text = "" },
        topdelete    = { text = "" },
        changedelete = { text = "▎" },
        untracked    = { text = "▎" },
      },
      signs_staged = {
        add          = { text = "▎" },
        change       = { text = "▎" },
        delete       = { text = "" },
        topdelete    = { text = "" },
        changedelete = { text = "▎" },
      },
      signs_staged_enable = true,
      current_line_blame = true,
      current_line_blame_opts = {
        delay = 500,
        virt_text_pos = "eol",
      },
      -- No `on_attach` here on purpose. LazyVim already installs a complete
      -- gitsigns keymap set (]h/[h with diff-mode awareness, ]H/[H first/last
      -- hunk, visual-mode stage/reset, <leader>gh{S,u,R,B,D}, and the `ih` hunk
      -- text object). Defining one here *replaces* LazyVim's instead of adding
      -- to it, which silently dropped all of those.
    },
  },
}
