return {
  {
    "obsidian-nvim/obsidian.nvim",
    version = "*",
    lazy = true,
    ft = "markdown",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    keys = {
      { "<leader>on", "<cmd>Obsidian new<cr>", desc = "New Note" },
      { "<leader>od", "<cmd>Obsidian today<cr>", desc = "Daily Note" },
      { "<leader>os", "<cmd>Obsidian search<cr>", desc = "Search Notes" },
      { "<leader>of", "<cmd>Obsidian follow_link<cr>", desc = "Follow Link" },
      { "<leader>ob", "<cmd>Obsidian backlinks<cr>", desc = "Backlinks" },
      { "<leader>ot", "<cmd>Obsidian tags<cr>", desc = "Search Tags" },
      { "<leader>ol", "<cmd>Obsidian links<cr>", desc = "List Links" },
      { "<leader>oq", "<cmd>Obsidian quick_switch<cr>", desc = "Quick Switch" },
      { "<leader>op", "<cmd>Obsidian paste_img<cr>", desc = "Paste Image" },
      { "<leader>or", "<cmd>Obsidian rename<cr>", desc = "Rename Note" },
    },
    opts = {
      workspaces = {
        {
          name = "wizeline",
          path = "~/Developer/wizeline/wizeline-vault",
        },
      },
      daily_notes = {
        folder = "daily",
        date_format = "%Y-%m-%d",
        template = nil,
      },
      completion = {
        nvim_cmp = false,
        blink = true,
        min_chars = 2,
      },
      legacy_commands = false,
      new_notes_location = "current_dir",
      link = {
        style = "wiki",
      },
      checkbox = {
        enabled = true,
        order = { " ", "x" },
      },
      ui = {
        enable = false,
      },
    },
  },
}
