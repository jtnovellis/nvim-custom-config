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
