-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- ── nvim-ufo: fold peek / LSP hover ──
local function smart_hover()
  local ufo = require("ufo")
  local winid = ufo.peekFoldedLinesUnderCursor()
  if not winid then
    vim.lsp.buf.hover()
  end
end

vim.keymap.set("n", "K", smart_hover, { desc = "Peek Fold or LSP Hover" })

-- LazyVim's <leader>K normally runs `norm! K` (builtin keywordprg / :Man), which
-- always errors on TS/JS/Python/Dart buffers. Override it to reuse smart_hover.
vim.keymap.set("n", "<leader>K", smart_hover, { desc = "Peek Fold or LSP Hover" })

-- ── Single-buffer sweep toggle ──
-- The BufEnter sweep in config/autocmds.lua keeps the buffer list at one. Turn
-- it off for a refactor that wants several files open at once; turning it back
-- on sweeps immediately rather than waiting for the next buffer switch.
--
-- `get` treats nil as enabled so the toggle reads correctly no matter which of
-- keymaps.lua / autocmds.lua LazyVim sources first on VeryLazy.
Snacks.toggle
  .new({
    id = "single_buffer",
    name = "Single Buffer",
    get = function()
      return vim.g.single_buffer_enabled ~= false
    end,
    set = function(state)
      vim.g.single_buffer_enabled = state
      if state then
        vim.cmd.SingleBufferSweep()
      end
    end,
  })
  :map("<leader>uB")
