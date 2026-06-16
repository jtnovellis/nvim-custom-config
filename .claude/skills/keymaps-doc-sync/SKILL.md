---
name: keymaps-doc-sync
description: >-
  Keep KEYMAPS.md in sync with this Neovim config. Use this skill WHENEVER you
  add, change, or remove a keymap, plugin, or notable config behavior in this
  repo — editing anything under lua/config/ (keymaps.lua, options.lua,
  autocmds.lua) or lua/plugins/*.lua, adding/removing a plugin spec, toggling a
  LazyVim extra, or changing format-on-save / LSP / theme / autocmd behavior.
  KEYMAPS.md is the hand-maintained user manual and is expected to stay exact, so
  treat the doc update as part of the change, not an afterthought — even for a
  one-line keymap tweak. Trigger even when the user only says "add a keymap for
  X" or "install plugin Y" without mentioning docs.
---

# Keymaps Doc Sync

## Why this exists

`KEYMAPS.md` is a hand-maintained, exhaustive user manual (~1,400 lines, 49
sections) for this LazyVim config. `CLAUDE.md` makes keeping it accurate a
standing requirement. The doc has no generator — it drifts the moment a keymap,
plugin, or behavior changes and the table isn't touched. Your job is to make the
documentation update an inseparable part of any config change, so the manual
never lies to its reader.

This matters because the user navigates their entire editor through this file. A
stale row (a key that no longer resolves, a plugin that was removed, a default
that flipped) is worse than no row — it sends them down a dead end.

## When a change counts

Update `KEYMAPS.md` when a config edit changes anything a reader could look up:

- **Keymaps** — added, removed, or remapped in `lua/config/keymaps.lua` or in a
  plugin spec's `keys = {...}` / `opts` under `lua/plugins/*.lua`.
- **Plugins** — a spec added or removed, or its role meaningfully changed
  (update the Plugin Catalog, §45).
- **Extras** — a LazyVim extra enabled/disabled (these pull in keymaps and
  plugins; reflect them and remember `lazy.lua` + `lazyvim.json` must stay in
  sync per CLAUDE.md).
- **Behaviors** — autocmds, editor options, format/lint-on-save, LSP server
  choice, theme/appearance — anything documented in §46 Config Behaviors.

A pure refactor that changes no observable key, plugin, or behavior needs no doc
edit. When unsure, ask: "could a reader of KEYMAPS.md notice this?" If yes,
update it.

## Workflow

1. **Make the config change first**, or read the diff if it's already made
   (`git diff`). Know the concrete before/after: exact `<lhs>`, mode, action,
   and whether it's **custom** (defined in this repo) or a **LazyVim default**.

2. **Locate the right section(s).** KEYMAPS.md is organized by concern, not by
   file, so one edited file can touch several sections (e.g. a new git keymap
   hits §33 *and* maybe the Cheatsheet and Leader-prefix map). Use
   `references/section-map.md` to map the file/topic you changed to the sections
   that must be updated. Don't grep blindly — the map is faster and catches the
   secondary tables people forget.

3. **Edit the table(s) to match reality**, following the style rules below.
   - Add/edit/remove the specific row.
   - If the key is one of the everyday ones, also reflect it in the
     **Cheatsheet** (§ "30 most-used keys") and the **Leader-prefix map** —
     these are curated, not exhaustive, so use judgment about whether it belongs.
   - If you added/removed a `<leader>` *group*, update the Leader-prefix map and
     the relevant section header.
   - If a plugin changed, update the **Plugin Catalog** (§45) and, if it carries
     keymaps, its own section.

4. **Verify the keymap actually resolves** before documenting it as working —
   guessing is how the manual goes wrong. Per CLAUDE.md, load headless and probe:

   ```bash
   nvim --headless \
     -c 'lua require("lazy").load({ plugins = { "<plugin-name>" } })' \
     -c 'lua vim.fn.writefile({ vim.inspect(vim.fn.maparg("<lhs>", "n")) }, "/tmp/maparg.txt")' \
     -c 'qa'
   cat /tmp/maparg.txt
   ```

   Headless `print()` doesn't flush reliably — write to a file and `cat` it.
   This confirms the `<lhs>`, mode, and that it isn't shadowed by another
   provider (longest-match resolution makes collisions non-obvious; §48 of the
   manual documents known precedence cases — add to it if you discover a new one).

5. **If you edited Lua, run `stylua lua/`** (the repo's only lint/build step) so
   the config change itself stays clean. This is separate from the doc edit but
   part of leaving the repo correct.

6. **Re-read your KEYMAPS.md edit in context.** Confirm the surrounding table's
   alignment still reads cleanly and you put the row in the section a user would
   actually look in.

## Style rules (match the existing manual exactly)

The manual has a consistent voice; a row that breaks it stands out. Mirror what's
already there:

- **GFM pipe tables.** Most are two columns: `| Key | Action |`. Some sections
  use `| Plugin | Purpose |` or `| Behavior | Detail |` — match the section
  you're in.
- **Every key in backticks**: `` `<leader>gn` ``, `` `]h` / `[h` ``, `` `<C-s>` ``.
  Write chords as `<C-...>`, shift as `<S-...>`, leader as `<leader>`, and
  combine alternatives with ` / ` (e.g. `` `<S-h>` / `<S-l>` ``).
- **Mark provenance.** Custom maps (defined in this repo) live under a
  `### Custom (this config)` subheading or are tagged `(custom)` inline, kept
  distinct from LazyVim defaults. Preserve that split — it tells the reader what
  they can grep for in `lua/`.
- **Terse, imperative actions.** "Stage hunk", "Go to definition", "Run nearest
  test" — not full sentences, no trailing period in table cells.
- **No emoji, no box-drawing characters.** Plain GFM only.
- **Table of Contents & anchors.** If you add or rename a section heading, update
  the Table of Contents (top of file) and its anchor link. GFM anchors lowercase
  the heading, drop punctuation, and turn spaces into hyphens (and `&` becomes a
  doubled hyphen because the surrounding spaces collapse — see existing entries
  like `#2-motions--navigation`).
- **Keep section intros.** Many sections open with a one-line prose description
  of the plugin/layer before the table; preserve or update it, don't drop it.

## Example

You add a custom keymap `<leader>gW` to copy the current line's git permalink,
defined in `lua/plugins/git.lua`. Per the section map that's §35 (Git Pickers &
Browse), and it's an everyday-ish git action so consider the Cheatsheet.

In §35, the existing browse rows look like:

```markdown
| `<leader>gB` | Git browse (open in browser) — n/v |
| `<leader>gY` | Git browse (copy URL) — n/v       |
```

Add, in the same alignment and voice:

```markdown
| `<leader>gW` | Git permalink (copy line URL) — n/v |
```

Then verify it resolves with the `maparg` probe, run `stylua lua/`, and you're
done. The manual stayed true with the change instead of after it.
