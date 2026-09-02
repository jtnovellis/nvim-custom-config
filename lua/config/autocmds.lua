-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua

-- Highlight yanked text briefly
vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("highlight_yank", { clear = true }),
  callback = function()
    vim.hl.on_yank({ higroup = "IncSearch", timeout = 200 })
  end,
})

-- Auto-reload files changed outside of nvim
vim.opt.autoread = true
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
  group = vim.api.nvim_create_augroup("auto_reload", { clear = true }),
  callback = function()
    if vim.fn.mode() ~= "c" then
      vim.cmd("checktime")
    end
  end,
})

-- Remove trailing whitespace on save.
--
-- Skips anything that is not a plain file buffer (oil:// listings, terminals,
-- dap-ui, quickfix -- rewriting those corrupts the buffer's own format) and
-- skips markdown, where two trailing spaces are a deliberate hard line break
-- (markdownlint's MD009 allows exactly two; see .markdownlint-cli2.yaml).
--
-- `keeppatterns` is required: a bare :%s stores the pattern in the search
-- register, so every save would leave `n` jumping between trailing blanks and
-- hlsearch lit up.
local trim_skip_ft = { markdown = true, ["markdown.mdx"] = true }

vim.api.nvim_create_autocmd("BufWritePre", {
  group = vim.api.nvim_create_augroup("trim_whitespace", { clear = true }),
  pattern = "*",
  callback = function(args)
    if vim.bo[args.buf].buftype ~= "" or not vim.bo[args.buf].modifiable then
      return
    end
    if trim_skip_ft[vim.bo[args.buf].filetype] then
      return
    end
    local view = vim.fn.winsaveview()
    vim.cmd([[keeppatterns %s/\s\+$//e]])
    vim.fn.winrestview(view)
  end,
})

-- Single-buffer workflow.
--
-- oil is the file explorer here, and every file opened from an oil listing adds
-- another buffer, so the list grows all session. This sweeps it back down to the
-- one buffer being edited: on entering a file, every other file buffer that is
-- safe to drop gets `:bdelete`d. Navigation is meant to run through `-` (oil),
-- `<leader>ff` and the jumplist rather than `<S-h>`/`<S-l>`.
--
-- Nothing is lost by the wipe: `undofile` is on (LazyVim default), so reopening
-- a file restores its full undo history.
--
-- Four guards decide what survives:
--   * `buftype ~= ""`  -- oil listings, terminals, quickfix, dap-ui. Entering one
--     is not a file switch, so it neither triggers a sweep nor counts as the
--     buffer to keep.
--   * `not buflisted`  -- already dropped, or never meant to be in the list.
--   * `modified`       -- unsaved work is never discarded.
--   * visible in a window -- `win_findbuf` searches every tabpage, not just the
--     current one, so splits, diffs and other tabs keep their buffers.
--
-- The sweep is deferred with `vim.schedule`: deleting buffers from inside the
-- BufEnter that is still settling can pull windows out from under it.
--
-- Escape hatch: `vim.g.single_buffer_enabled` gates the automatic sweep, so it
-- can be switched off for a refactor that wants several files open at once.
-- `<leader>uB` toggles it (see config/keymaps.lua). `:SingleBufferSweep` ignores
-- the flag and collapses the list on demand -- which is how you tidy up after a
-- session restore, since persistence reopens every buffer the session held.
vim.g.single_buffer_enabled = true

local function sweep_buffers()
  local keep = vim.api.nvim_get_current_buf()
  if vim.bo[keep].buftype ~= "" then
    return
  end
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if
      buf ~= keep
      and vim.bo[buf].buflisted
      and vim.bo[buf].buftype == ""
      and not vim.bo[buf].modified
      and #vim.fn.win_findbuf(buf) == 0
    then
      pcall(vim.api.nvim_buf_delete, buf, {})
    end
  end
end

vim.api.nvim_create_user_command("SingleBufferSweep", function()
  sweep_buffers()
end, { desc = "Close every buffer but the current one (runs even when the sweep is off)" })

vim.api.nvim_create_autocmd("BufEnter", {
  group = vim.api.nvim_create_augroup("single_buffer", { clear = true }),
  callback = function(args)
    if not vim.g.single_buffer_enabled then
      return
    end
    if vim.bo[args.buf].buftype ~= "" or not vim.bo[args.buf].buflisted then
      return
    end
    vim.schedule(sweep_buffers)
  end,
})
