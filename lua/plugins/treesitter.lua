-- lazy.nvim concatenates list-valued opts, so this list is *added* to whatever the
-- enabled LazyVim extras already request; nvim-treesitter dedupes on install. Most of
-- these overlap with an extra on purpose, so the parser survives if that extra is ever
-- toggled off in `lazyvim.json`.
return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "css",
        "scss",
        "html",
        "tsx",
        "typescript",
        "javascript",
        "graphql",
        "prisma",
        "dockerfile",
        "bash",
        "lua",
        "json",
        "json5",
        "yaml",
        "markdown",
        "markdown_inline",
        "regex",
        "gitcommit",
        "gitignore",
        "diff",
        "dart",
        "python",
        "toml",
        "ninja",
        "rst",
      },
    },
  },
}
