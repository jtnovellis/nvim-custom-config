-- Point markdownlint-cli2 at a single config so disabled rules (e.g.
-- MD013/line-length) are silenced in every project's markdown, regardless of cwd.
--
-- Why the explicit --config: markdownlint-cli2 only searches for a config file
-- from the linted file's directory *up to* the current working directory, and
-- nvim-lint runs it over stdin with cwd = the project root. So it never finds a
-- config outside the project on its own. Passing --config forces it every time.
--
-- The file lives in this repo (`.markdownlint-cli2.yaml`) and is resolved via
-- stdpath("config"), so linting works from a fresh clone with no extra setup.
-- `~/.markdownlint-cli2.yaml` is a symlink to it, which is what the
-- markdownlint-cli2 CLI picks up outside Neovim -- but nvim does not depend on
-- that symlink. A missing config file makes the linter exit non-zero with no
-- parseable output, and because nvim-lint sets ignore_exitcode for this linter,
-- it fails *silently* with zero diagnostics. Hence resolving it in-repo.
--
-- Edit the rules themselves in .markdownlint-cli2.yaml (not here).
return {
  "mfussenegger/nvim-lint",
  opts = {
    linters = {
      ["markdownlint-cli2"] = {
        args = { "--config", vim.fn.stdpath("config") .. "/.markdownlint-cli2.yaml", "-" },
      },
    },
  },
}
