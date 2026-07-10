-- Point markdownlint-cli2 at a single global config so disabled rules (e.g.
-- MD013/line-length) are silenced in every project's markdown, regardless of cwd.
--
-- Why the explicit --config: markdownlint-cli2 only searches for a config file
-- from the linted file's directory *up to* the current working directory, and
-- nvim-lint runs it over stdin with cwd = the project root. So it never finds a
-- home-directory config on its own. Passing --config forces it every time.
--
-- Edit the rules themselves in ~/.markdownlint-cli2.yaml (not here).
return {
  "mfussenegger/nvim-lint",
  opts = {
    linters = {
      ["markdownlint-cli2"] = {
        args = { "--config", vim.fn.expand("~/.markdownlint-cli2.yaml"), "-" },
      },
    },
  },
}
