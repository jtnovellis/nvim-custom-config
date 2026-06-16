return {
  -- Database client: query MySQL/Postgres/SQLite/etc. from buffers
  {
    "tpope/vim-dadbod",
    cmd = { "DB" },
    dependencies = {
      {
        "kristijanhusak/vim-dadbod-ui",
        dependencies = { "tpope/vim-dadbod" },
        cmd = { "DBUI", "DBUIToggle", "DBUIAddConnection", "DBUIFindBuffer" },
        init = function()
          vim.g.db_ui_use_nerd_fonts = 1
          vim.g.db_ui_show_database_icon = 1
          vim.g.db_ui_force_echo_notifications = 1
          vim.g.db_ui_win_position = "left"
          vim.g.db_ui_winwidth = 40
          vim.g.db_ui_save_location = vim.fn.stdpath("data") .. "/db_ui"
          vim.g.db_ui_tmp_query_location = vim.fn.stdpath("data") .. "/db_ui/tmp"
        end,
      },
      {
        "kristijanhusak/vim-dadbod-completion",
        ft = { "sql", "mysql", "plsql" },
      },
    },
    keys = {
      { "<leader>Du", "<cmd>DBUIToggle<cr>",         desc = "Toggle DB UI" },
      { "<leader>Df", "<cmd>DBUIFindBuffer<cr>",     desc = "Find DB Buffer" },
      { "<leader>Dr", "<cmd>DBUIRenameBuffer<cr>",   desc = "Rename DB Buffer" },
      { "<leader>Da", "<cmd>DBUIAddConnection<cr>",  desc = "Add DB Connection" },
      { "<leader>Dq", "<cmd>DBUILastQueryInfo<cr>",  desc = "Last Query Info" },
    },
  },
}
