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
