-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Make Mason binaries (e.g. the tree-sitter CLI used to build parsers) available
-- even before mason.nvim loads — same thing mason does on setup.
local mason_bin = vim.fn.stdpath("data") .. "/mason/bin"
if not vim.env.PATH:find(mason_bin, 1, true) then
  vim.env.PATH = mason_bin .. ":" .. vim.env.PATH
end

-- Formatters/linters only run in projects that configure them:
-- Prettier needs a .prettierrc; Biome, Oxc and ESLint already require their own config files.
vim.g.lazyvim_prettier_needs_config = true

-- Transparent UI: borders separate floats from the buffer, no blending against a missing bg.
vim.o.winborder = "rounded"
vim.o.pumblend = 0

-- Mode-colored cursor (highlight groups are defined in config/mode_colors.lua).
vim.o.guicursor = table.concat({
  "n:block-CursorNormal",
  "v:block-CursorVisual",
  "c:block-CursorCommand",
  "i-ci-ve:ver25-CursorInsert",
  "r-cr-o:hor20-CursorReplace",
  "t:ver25-CursorInsert",
}, ",")

-- Filetypes for the stack (.mdx is handled by LazyVim's markdown extra as "markdown.mdx")
vim.filetype.add({
  filename = {
    ["bun.lock"] = "jsonc",
    [".env"] = "env",
  },
  pattern = {
    -- Override LazyVim's dotfiles extra, which treats .env variants as shell scripts.
    ["%.env%..*"] = { "env", { priority = 1 } },
  },
})
