# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

A personal Neovim configuration built on **[LazyVim](https://www.lazyvim.org/)** (a distro layered
on `lazy.nvim`), not a standalone application. There is no build/test/run cycle in the usual sense —
"running it" means launching `nvim` and "testing a change" means reloading the config. Target stack
the user works in: JavaScript, TypeScript, React, Flutter/Dart, Python, CSS, HTML, Tailwind, YAML,
Docker, Markdown.

**Hard constraint: no AI plugins.** Do not add Copilot, avante, codecompanion, or any chat/code
assistant plugin. This is a deliberate, standing decision.

## Commands

- **Format Lua** (the only "lint/build" step): `stylua lua/` — config in `stylua.toml` (2-space
  indent, 120 column width). Run after editing any `.lua` file. Caveat: `db.lua`, `editor.lua`
  and `git.lua` do **not** currently satisfy `stylua --check` on purpose — they use aligned `=`
  columns and single-line `keys` entries that stylua would explode. Format the code you add, but
  don't run `stylua lua/` across the repo unless you mean to reflow those three.
- **Syntax-check a Lua file headlessly** (no UI):
  `nvim --headless -c "luafile <path>" -c "qa"` — surfaces parse/load errors.
- **Verify a keymap resolves** (ground truth, not guesswork): launch headless, force-load the plugin
  with `require("lazy").load({ plugins = { "<name>" } })`, then `vim.fn.maparg("<lhs>", "<mode>")`.
  Headless `print()` does not flush reliably — write results with `vim.fn.writefile(...)` and `cat`
  the file.
- **Inside a running nvim**: `:Lazy` (plugin manager, `<leader>l`), `:LazyExtras` (toggle extras),
  `:checkhealth` (diagnose LSP/treesitter/plugin issues), `:LazyHealth`.
- Plugin versions are pinned in `lazy-lock.json` (committed). `version = false` in `lazy.lua` means
  plugins track latest git commit; the lockfile is the reproducibility anchor — `:Lazy update` / `:Lazy restore`.

## Architecture

**Load order (`init.lua` → `lua/config/lazy.lua`):** bootstrap `lazy.nvim` → load `LazyVim/LazyVim`
core → import **extras** → import the user's `plugins/` directory **last** so it overrides everything.
`lua/config/{options,keymaps,autocmds}.lua` are auto-sourced by LazyVim (options before startup,
keymaps/autocmds on `VeryLazy`).

**`lazyvim.json` is the single source of truth for extras.** LazyVim's own
`lazyvim/plugins/xtras.lua` imports every extra listed there, so it loads for real — it is not
just UI state. `lua/config/lazy.lua` deliberately declares **no** extras: an extra imported there
also loads, but `:LazyExtras` cannot see or toggle it, and the two lists drift silently. That
already happened once — `astro`, `go`, `rust`, `terraform`, and `toml` got enabled through the UI
and pulled in rustaceanvim, crates.nvim, neotest-golang, nvim-dap-go, gopls, rust_analyzer and a
Go toolchain Mason retried (and failed) on every startup, while `lazy.lua` showed no sign of it.

Add or remove extras with `:LazyExtras` (or by editing `lazyvim.json`), never by adding an import
to `lazy.lua`. After removing one, run `:Lazy clean` so orphaned plugins and their `lazy-lock.json`
entries go too.

**How customization works (critical):** every file in `lua/plugins/*.lua` returns a lazy.nvim spec
table that is **merged into** the corresponding LazyVim default by plugin repo name. To extend, return
`{ "<repo>", opts = {...} }` and LazyVim deep-merges your `opts` over its defaults — you rarely
replace a whole config. Patterns in use here:

- `opts = function(_, opts) ... end` — mutate/extend the existing opts table (see `ui.lua` lualine).
- `opts = {}` table — deep-merged (most files).
- `config = function(_, opts) require(...).setup(opts) end` — take full control of setup (colorscheme, colorizer).
- `enabled = false` — disable a LazyVim default (`oil.lua` disables `neo-tree`).

**Two merge traps that fail silently — both have already bitten this repo:**

- **List-valued opts concatenate, they don't replace.** Restating a LazyVim list verbatim
  duplicates it. `completion.lua` once redeclared blink's `sources.default`, producing
  `{ lsp, path, snippets, buffer, lsp, path, snippets, buffer }`. The same mechanism makes the
  `ensure_installed` lists in `lsp.lua` / `treesitter.lua` additive, which *is* what you want
  there — the overlap with LazyVim's own entries is deliberate insurance against an extra being
  toggled off, and both tools dedupe on install. Verify a merged result with
  `LazyVim.opts("<plugin>")` in a headless probe, not by reading the spec.
- **`on_attach` / `config` replace, they don't extend.** A key-defining `on_attach` (gitsigns) or
  a `config` function (bufferline) overrides LazyVim's entirely and takes its extras down with it —
  gitsigns lost `]H`/`[H`, visual stage/reset, `<leader>gh{S,u,R,B,D}` and the `ih` text object;
  bufferline lost the `BufAdd`/`BufDelete` autocmd that repairs it after a session restore. Prefer
  `opts = function(_, opts) ... end` and let LazyVim's own `config` run.

Files are grouped by concern, not by plugin: `ui.lua` (theme surfaces), `editor.lua`, `lsp.lua`,
`completion.lua`, `formatting.lua`, `linting.lua`, `treesitter.lua`, `git.lua`, `oil.lua`, `db.lua`,
`testing.lua`, `flutter.lua`, `colorscheme.lua`.

**Deliberate stack choices (don't "fix" these back to LazyVim defaults):**

- File explorer is **oil.nvim** (`-` opens parent, `<leader>fo` float); neo-tree is disabled.
- Picker/dashboard/notifier is **snacks.nvim**; completion is **blink.cmp**; theme is
  **catppuccin** (mocha flavour, `colorscheme.lua`).
- Python LSP is **basedpyright** + **ruff** (set via `vim.g.lazyvim_python_lsp` in `options.lua`).
- TypeScript LSP is **vtsls**. ESLint auto-format on save is on (`vim.g.lazyvim_eslint_auto_format`).
- Markdown linting (`markdownlint-cli2` via nvim-lint) is forced to read `.markdownlint-cli2.yaml`
  through `--config` in `linting.lua`, resolved via `stdpath("config")` so it works from a fresh
  clone. This is deliberate: the tool only searches from the file's dir up to cwd, so a config
  outside the project is never found on its own. `~/.markdownlint-cli2.yaml` is a symlink to the
  repo copy for CLI use outside nvim; nvim does not depend on that symlink. Change rules in
  `.markdownlint-cli2.yaml`, not in `linting.lua`. Note a missing config makes the linter exit
  non-zero with no parseable output, and nvim-lint's `ignore_exitcode` makes that fail **silently**
  with zero diagnostics — so verify linting still reports after touching this.
- Scroll animation is **mini.animate** only — the `ui.mini-animate` extra disables `snacks.scroll`,
  so do **not** add neoscroll or a second scroll animator (it was removed for exactly this reason).

**Three text-object providers coexist** — mini.ai, nvim-treesitter-textobjects, and
nvim-various-textobjs. They're deconflicted in `editor.lua` via various-textobjs' `disabledDefaults`
(brackets/quotes/argument/greedy-indent yield to mini.ai). When touching text-object keymaps, verify
with the `maparg` probe above — longest-match resolution makes collisions non-obvious.

**Folding is nvim-ufo**, intentionally kept over Neovim's native `vim.lsp.foldexpr` for fold-peek on
`K` and the "··· N lines" fold text. The `K` handler (`config/keymaps.lua` `smart_hover`) peeks a fold
if one exists, else LSP hover. Note `<leader>K` is overridden there too because LazyVim's default fires
`norm! K` (builtin keywordprg / `:Man`), which always errors in code buffers.

## KEYMAPS.md

`KEYMAPS.md` is a hand-maintained, exhaustive user manual (~1,400 lines) documenting every reachable
keybinding plus a plugin catalog, workflow walkthroughs, and config behaviors. **When you change a
keymap, plugin, or notable behavior, update KEYMAPS.md to match** — it is the single-source reference
and is expected to stay accurate. Style: terse GFM `| Key | Action |` tables, backticks for every key,
no emoji, no box-drawing.

## Non-keymap behaviors (in `config/`)

- `autocmds.lua`: trims trailing whitespace on save — but skips markdown (two trailing spaces are
  a hard line break, which markdownlint's MD009 allows) and any buffer with a non-empty `buftype`
  (oil listings, terminals, quickfix), and uses `keeppatterns` so the search register survives;
  auto-reloads files changed on disk (`FocusGained`/`BufEnter`/`CursorHold`); highlights yanked
  text for 200ms.
- `options.lua`: `conceallevel=2`, `scrolloff`/`sidescrolloff=8`, `cursorline` on, and
  `pumblend`/`winblend=0`. The blend values are 0 because catppuccin's `transparent_background`
  is on (`colorscheme.lua`) — Neovim does no blending of its own, so floats take the terminal
  background cleanly instead of double-blending.
