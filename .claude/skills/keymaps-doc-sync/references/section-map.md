# Config file → KEYMAPS.md section map

KEYMAPS.md is organized **by concern, not by file**. One edited Lua file can
touch several doc sections. Look up what you changed below and update *every*
listed section. Secondary tables (Cheatsheet, Leader-prefix map, Table of
Contents, Plugin Catalog) are the ones most often forgotten — they're flagged.

Section numbers refer to the `## N. Title` headings in KEYMAPS.md. The three
always-check secondary tables live near the top of the file:

- **Cheatsheet** — "30 most-used keys" (curated; only everyday keys).
- **Leader-prefix map** — what each `<leader>X` group is for (update when a
  group is added/removed/repurposed).
- **Table of Contents** — update only when a `## N.` heading is added/renamed.

And one always-check reference table near the bottom:

- **§45 Plugin Catalog** — update whenever a plugin spec is added or removed.

---

## By config file

### lua/config/keymaps.lua  (custom global keymaps)

Defines the repo's own keymaps and overrides. Depending on what you touched:

- Window/split/buffer/tab keys → §10, §11, §12
- UI toggle keys (`<leader>u*`) → §13
- LSP / hover (`smart_hover` on `K`, `<leader>K`) → §19, §27 (fold-peek), §48 (precedence)
- Refactoring (`<leader>r*`) → §23
- Multi-cursor (`<leader>m*`) → §26
- Anything new → also Cheatsheet + Leader-prefix map if it's an everyday key or a new group.
Mark these rows as **custom** (`### Custom (this config)` or `(custom)` inline).

### lua/config/options.lua  (editor options + LazyVim globals)

- `vim.opt.*` (scrolloff, conceallevel, cursorline, pumblend, winblend, …) → §46 "Editor options"
- `vim.g.lazyvim_python_lsp` → §46 "Formatting / linting" (Python LSP row) and §30
- `vim.g.lazyvim_eslint_auto_format` → §46 "Formatting / linting"
- No keymaps live here; never add key rows from this file.

### lua/config/autocmds.lua  (auto behaviors)

- Trailing-whitespace trim, file auto-reload, yank highlight, etc. → §46 "Autocommands"
- These are behaviors, not keys → §46 only (plus a workflow note in §47 if relevant).

### lua/config/lazy.lua  (lazy.nvim bootstrap + options)

- Holds no extras. It imports `lazyvim.plugins` (which pulls in every extra listed
  in `lazyvim.json`) and then the local `plugins` dir. Changes here are usually
  lazy.nvim options → §46 "Plugin management".

### lazyvim.json  (the extras list — single source of truth)

- Enabling/disabling a LazyVim extra changes keymaps AND plugins → update whichever
  feature section the extra serves, the Plugin Catalog (§45), and Leader-prefix map
  if it adds a group.
- Edit it with `:LazyExtras` (or by hand), never by adding imports to `lazy.lua` —
  an extra declared in `lazy.lua` loads but is invisible to the `:LazyExtras` UI,
  which is how the two used to drift apart.
- After removing an extra, run `:Lazy clean` so orphaned plugins and their
  `lazy-lock.json` entries go away too.

---

## By plugin file (lua/plugins/*.lua)

| File | Primary doc section(s) | Also check |
| ---- | ---------------------- | ---------- |
| `ui.lua` | §13 UI Toggles, §43 Notifications & Noice, §44 Scratch/Profiler/Toggles | §45 (Colorscheme/UI), §46 Appearance |
| `colorscheme.lua` | §46 "Appearance" (theme, true-black, dashboard wordmark) | §45 (Colorscheme/UI) |
| `editor.lua` | §16 Flash, §17 Oil, §24 Text Objects & Surround, §25 Treesitter motions, §40 Yanky, §41 Sessions | §7 (built-in vs custom text objs), §45 (Editing), §48 (text-object precedence) |
| `lsp.lua` | §19 LSP, §21 Diagnostics & Trouble | §45 (LSP/completion/languages) |
| `completion.lua` | §20 Completion (blink.cmp) | §45 |
| `formatting.lua` | §22 Formatting & Linting | §46 "Formatting / linting", §45 |
| `treesitter.lua` | §25 Treesitter Selection & Motions, §28 Comments & Auto-tags | §45 |
| `git.lua` | §33 Gitsigns, §34 Neogit & Diffview, §35 Git Pickers & Browse | Cheatsheet (git keys), Leader-prefix `<leader>g`, §45 (Git), §47 "Git review loop" |
| `oil.lua` | §17 Oil — File Explorer | Cheatsheet (`-`, `<leader>e`), §45 (File management) |
| `db.lua` | §39 Database (dadbod) | Leader-prefix `<leader>D`, §45, §47 "Database query" |
| `testing.lua` | §36 Testing (Neotest) | Leader-prefix `<leader>t`, §45, §47 "Debug a TS/Vitest test" |
| `flutter.lua` | §31 Flutter / Dart | Leader-prefix `<leader>F`, §45, §47 "Flutter hot-reload" |

Notes:

- **kulala / HTTP** (§38, `<leader>R`) comes from the `util.rest` extra in
  `lazyvim.json`, not a file in `lua/plugins/`. Edit §38 + Leader-prefix
  `<leader>R` + §47 "HTTP request with kulala".
- **DAP / debugging** (§37, `<leader>d`) is largely LazyVim extras + spec; if you
  add debug keymaps update §37, Leader-prefix `<leader>d`, and §47 debug walkthroughs.
- **Pickers / search** (§14, §15) are snacks-driven LazyVim defaults; touch these
  if you remap `<leader>f*` / `<leader>s*` or change picker behavior.

---

## Cross-cutting sections to remember

- **§47 Workflow Walkthroughs** — step-by-step recipes that name specific keys.
  If you change a key referenced in a walkthrough, fix the walkthrough too, or it
  silently breaks.
- **§48 Key Precedence Notes** — when a new keymap could collide with an existing
  provider (mini.ai vs treesitter-textobjs vs various-textobjs; `K` hover/fold),
  document the resolution here. Verify with the `maparg` probe in SKILL.md.
- **§49 Vim Power Combos** — only if you add a noteworthy custom combo worth
  teaching.
