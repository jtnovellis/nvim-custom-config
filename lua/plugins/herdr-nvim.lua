-- herdr-nvim: Neovim inside Herdr (one sidebar daemon per Herdr tab), plus
-- talking to the agents in the workspace from the buffer you are in.
--
--   <leader>ac  ask the agent about this line / visual selection
--   <leader>ar  follow up, no code attached
--   <leader>aa  queue a comment (the batch-review path)
--   <leader>al  list comments (hover to preview, ⏎ edit, d delete, o go)
--   <leader>as  paste all comments into the agent's input
--   <leader>aS  send all comments to the agent
--   :HerdrAskTarget / :HerdrPreview / :HerdrAgents / :checkhealth herdr-nvim
--
-- In the ask composer: <C-s> or ⏎ (normal mode) sends, <C-c> cancels. The
-- reply appears in the agent's own Herdr pane -- Herdr has no channel to
-- stream one back into Neovim.
--
-- `]a` / `[a` also cycle comments, but LazyVim's treesitter textobjects map
-- `]a` / `[a` to parameters buffer-locally, so those win in code buffers.

-- Set only in the headless daemon behind a Herdr sidebar (never in a plain nvim).
local in_sidebar = vim.env.HERDR_NVIM_DAEMON == "1"

return {
  {
    "jtnovellis/herdr-nvim",
    name = "herdr-nvim",
    -- Builds the Rust half: downloads a prebuilt release asset when one
    -- matches, otherwise `cargo build --release`.
    build = "sh scripts/build.sh",
    lazy = false,
    opts = {
      -- see README "Setup options"; defaults: keymaps on, signs off,
      -- clear_on_send = true, clear_on_paste = false, reload + quit guard on.
    },
  },

  -- In a sidebar, the UI is a remote client: every animation frame is a full
  -- grid redraw over the socket and through Herdr's pane renderer, which is
  -- what makes cursor/scroll animations stutter there. Keep them elsewhere.
  {
    "nvim-mini/mini.animate",
    cond = function()
      return not in_sidebar and vim.g.neovide == nil
    end,
  },
  {
    "folke/snacks.nvim",
    opts = function(_, opts)
      if not in_sidebar then
        return
      end
      vim.g.snacks_animate = false
      opts.scroll = vim.tbl_deep_extend("force", opts.scroll or {}, { enabled = false })
      opts.indent = vim.tbl_deep_extend("force", opts.indent or {}, { animate = { enabled = false } })
    end,
  },
}
