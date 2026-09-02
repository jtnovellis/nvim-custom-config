# Neovim Manual — Keymaps & Usage (JTNOVELLIS)

Complete reference for this LazyVim-based Neovim configuration.

- **Leader** = `Space` · **Local leader** = `Space`
- Built on [LazyVim](https://www.lazyvim.org/). Most keymaps below are inherited from
  LazyVim core/extras; sections marked **(custom)** are defined in this config's own files.
- Theme: `catppuccin` (mocha). Picker/completion: `snacks.nvim` +
  `blink.cmp`. File explorer: `oil.nvim` (neo-tree disabled).
- A key shown like `<leader>ff` means press `Space` then `f` then `f`.

## How to discover keymaps live

| Key / Command       | What it does                                              |
| ------------------- | -------------------------------------------------------- |
| `<leader>?`         | which-key: show all keymaps for the current buffer       |
| `<leader>sk`        | Search every keymap (fuzzy picker)                       |
| `<leader>` (wait)   | which-key popup appears showing the next possible keys   |
| `:LazyExtras`       | Browse/enable LazyVim language & feature extras          |
| `:Lazy`             | Plugin manager UI (`<leader>l`)                          |
| `:checkhealth`      | Diagnose plugin/LSP/treesitter issues                    |

---

## Table of Contents

**Quick start**

- [Cheatsheet — 30 most-used keys](#cheatsheet--30-most-used-keys)
- [Leader-prefix map](#leader-prefix-map)

**Part I — Vim Fundamentals**

- [1. Modes](#1-modes)
- [2. Motions & Navigation](#2-motions--navigation)
- [3. Editing & Operators](#3-editing--operators)
- [4. Visual / Selection](#4-visual--selection)
- [5. Registers & Clipboard](#5-registers--clipboard)
- [6. Search & Replace](#6-search--replace)
- [7. Built-in Text Objects](#7-built-in-text-objects)
- [8. Marks, Jumps, Macros, Dot-Repeat](#8-marks-jumps-macros-dot-repeat)

**Part II — Config Core (LazyVim)**

- [9. General Editing](#9-general-editing)
- [10. Windows & Splits](#10-windows--splits)
- [11. Buffers](#11-buffers)
- [12. Tabs](#12-tabs)
- [13. UI Toggles](#13-ui-toggles)

**Part III — Finding & Navigating**

- [14. Pickers (files, grep, everything)](#14-pickers-files-grep-everything)
- [15. Search Namespace `<leader>s`](#15-search-namespace-leaders)
- [16. Flash — Jump Anywhere](#16-flash--jump-anywhere)
- [17. Oil — File Explorer](#17-oil--file-explorer)
- [18. Symbols & Outline](#18-symbols--outline)

**Part IV — Coding**

- [19. LSP — Code Intelligence](#19-lsp--code-intelligence)
- [20. Completion (blink.cmp)](#20-completion-blinkcmp)
- [21. Diagnostics & Trouble](#21-diagnostics--trouble)
- [22. Formatting & Linting](#22-formatting--linting)
- [23. Refactoring](#23-refactoring)
- [24. Extra Text Objects & Surround](#24-extra-text-objects--surround)
- [25. Treesitter Selection & Motions](#25-treesitter-selection--motions)
- [26. Multi-Cursor](#26-multi-cursor)
- [27. Code Folding](#27-code-folding)
- [28. Comments & Auto-tags](#28-comments--auto-tags)

**Part V — Languages**

- [29. TypeScript / JavaScript / React](#29-typescript--javascript--react)
- [30. Python](#30-python)
- [31. Flutter / Dart](#31-flutter--dart)
- [32. Markdown](#32-markdown)

**Part VI — Git**

- [33. Gitsigns — Hunks & Blame](#33-gitsigns--hunks--blame)
- [34. Neogit & Diffview](#34-neogit--diffview)
- [35. Git Pickers & Browse](#35-git-pickers--browse)

**Part VII — Run / Test / Debug / Data**

- [36. Testing (Neotest)](#36-testing-neotest)
- [37. Debugging (DAP)](#37-debugging-dap)
- [38. HTTP Client (kulala)](#38-http-client-kulala)
- [39. Database (dadbod)](#39-database-dadbod)

**Part VIII — Misc & Productivity**

- [40. Yank Ring (yanky)](#40-yank-ring-yanky)
- [41. Sessions](#41-sessions)
- [42. Terminal](#42-terminal)
- [43. Notifications & Noice](#43-notifications--noice)
- [44. Scratch, Profiler & Toggles](#44-scratch-profiler--toggles)

**Part IX — Reference**

- [45. Plugin Catalog](#45-plugin-catalog)
- [46. Config Behaviors](#46-config-behaviors)
- [47. Workflow Walkthroughs](#47-workflow-walkthroughs)
- [48. Key Precedence Notes](#48-key-precedence-notes)
- [49. Vim Power Combos](#49-vim-power-combos)

---

## Cheatsheet — 30 most-used keys

The bindings you'll reach for every day.

| Key             | Action                                       |
| --------------- | -------------------------------------------- |
| `<leader><space>` | Find files (root dir)                      |
| `<leader>/`     | Grep across project                          |
| `<leader>e`     | File explorer (snacks) · `-` opens Oil       |
| `<C-o>` / `<C-i>` | Jump back / forward (jumplist)             |
| `<leader>bd`    | Delete buffer                                |
| `<C-h/j/k/l>`   | Move between windows                         |
| `s`             | Flash jump (2-char)                          |
| `gd`            | Go to definition                             |
| `gr`            | References                                   |
| `K`             | Hover docs (or peek fold)                    |
| `<leader>ca`    | Code action                                  |
| `<leader>cr`    | Rename symbol                                |
| `<leader>cf`    | Format buffer                                |
| `]d` / `[d`     | Next / prev diagnostic                       |
| `<leader>cd`    | Line diagnostics                             |
| `]h` / `[h`     | Next / prev git hunk                         |
| `<leader>gg`    | Lazygit                                      |
| `<leader>gn`    | Neogit (custom)                              |
| `<leader>p`     | Yank history                                 |
| `gcc`           | Toggle comment line                          |
| `<leader>-` / `<leader>\|` | Split below / right               |
| `<C-s>`         | Save file                                    |
| `<leader>qq`    | Quit all                                     |
| `<leader>l`     | Lazy (plugins)                               |
| `<leader>fn`    | New file                                     |
| `<leader>sr`    | Search & replace project-wide (grug-far)     |
| `<leader>xx`    | Diagnostics list (Trouble)                   |
| `za`            | Toggle fold                                  |
| `<leader>?`     | Show all keymaps (which-key)                 |

---

## Leader-prefix map

What each `<leader>` group is for. Press the prefix and wait for which-key.

| Prefix         | Group                                                    |
| -------------- | -------------------------------------------------------- |
| `<leader>f`    | **Find / files** — files, recent, projects, explorer     |
| `<leader>s`    | **Search** — grep, symbols, history, registers, TODOs    |
| `<leader>c`    | **Code** — LSP actions, rename, format; `cp` package-info |
| `<leader>r`    | **Refactor** (custom) — extract / inline / debug-print    |
| `<leader>g`    | **Git** — lazygit, status, log, blame; `gh` hunks; `gn` neogit |
| `<leader>x`    | **Diagnostics / Trouble** — lists, symbols, TODOs         |
| `<leader>b`    | **Buffers** — delete, pin, navigate                       |
| `<leader>w`    | **Windows** — split, close, zoom                          |
| `<leader>u`    | **UI toggles** — wrap, spell, diagnostics, theme, etc.    |
| `<leader>q`    | **Sessions / quit**                                       |
| `<leader>t`    | **Test** (Neotest) — run, watch, summary                  |
| `<leader>d`    | **Debug** (DAP) — breakpoints, step, REPL; `dP` python    |
| `<leader>F`    | **Flutter** (custom) — run, reload, devices, pub          |
| `<leader>R`    | **Rest / HTTP** (kulala) — send, env, inspect             |
| `<leader>D`    | **Database** (custom) — DBUI, connections                 |
| `<leader>m`    | **Multi-cursor** (custom)                                 |
| `<leader><tab>`| **Tabs**                                                  |
| `<leader>n`    | **Notifications**                                         |
| `<leader>.`    | **Scratch buffer**                                        |

---

# Part I — Vim Fundamentals

Generic Vim/Neovim mechanics. If you already know Vim, skip to [Part II](#part-ii--config-core-lazyvim).

## 1. Modes

| Key       | Action                                            |
| --------- | ------------------------------------------------- |
| `i` / `a` | Insert before / after cursor                      |
| `I` / `A` | Insert at line start / end                        |
| `o` / `O` | Open line below / above and insert                |
| `v`       | Visual (character) mode                            |
| `V`       | Visual line mode                                   |
| `<C-v>`   | Visual block mode                                  |
| `R`       | Replace mode                                       |
| `:`       | Command-line mode                                  |
| `<Esc>`   | Return to Normal mode (also clears search hl)      |

**Tip:** In this config `<Esc>` in normal mode also clears `hlsearch` and resets multicursor.

## 2. Motions & Navigation

### Basic movement

| Key             | Action                              |
| --------------- | ----------------------------------- |
| `h` `j` `k` `l` | Left, Down, Up, Right               |
| `j` / `k`       | Down/Up by **visual** line (wrap-aware in this config) |
| `w` / `W`       | Next word / WORD start              |
| `e` / `E`       | Next word / WORD end                |
| `b` / `B`       | Previous word / WORD start          |
| `0` / `^` / `$` | Line start / first non-blank / end  |
| `gg` / `G`      | First / last line                   |
| `{` / `}`       | Previous / next paragraph           |
| `%`             | Matching bracket                    |
| `f{c}` / `F{c}` | Jump to next/prev char `{c}` on line |
| `t{c}` / `T{c}` | Jump till before next/prev char     |
| `;` / `,`       | Repeat last `f/t` forward / backward |

### Scroll & screen

| Key       | Action                                  |
| --------- | --------------------------------------- |
| `<C-d>` / `<C-u>` | Half page down / up              |
| `<C-f>` / `<C-b>` | Full page forward / back         |
| `zz` / `zt` / `zb` | Center / top / bottom cursor line |
| `H` / `M` / `L`   | Top / middle / bottom of screen  |

**Note:** `scrolloff=8` keeps 8 lines of context above/below the cursor at all times.

## 3. Editing & Operators

Operators combine with motions/text-objects: `{operator}{motion}`.

| Operator | Action            |
| -------- | ----------------- |
| `d`      | Delete            |
| `c`      | Change (delete + insert) |
| `y`      | Yank (copy)       |
| `>` / `<`| Indent / dedent   |
| `=`      | Auto-indent       |
| `gu` / `gU` | Lowercase / uppercase |
| `g~`     | Toggle case       |

| Key       | Action                                  |
| --------- | --------------------------------------- |
| `x` / `X` | Delete char under / before cursor       |
| `r{c}`    | Replace single char with `{c}`          |
| `dd` / `cc` / `yy` | Delete / change / yank whole line |
| `D` / `C` / `Y` | To end of line                    |
| `J` / `gJ`| Join lines (with / without space)       |
| `u` / `<C-r>` | Undo / redo                         |
| `.`       | Repeat last change                      |

**Note:** `s` and `S` are remapped to **Flash** in this config (see [§16](#16-flash--jump-anywhere)).
For the builtin substitute use `cl` (= `s`) and `cc` (= `S`).

**Move lines:**

| Key       | Action                  |
| --------- | ----------------------- |
| `<A-j>`   | Move line/selection down |
| `<A-k>`   | Move line/selection up   |

## 4. Visual / Selection

| Key       | Action                                       |
| --------- | -------------------------------------------- |
| `v` / `V` / `<C-v>` | Char / line / block visual         |
| `gv`      | Reselect last visual selection               |
| `o`       | Jump to other end of selection               |
| `>` / `<` | Indent / dedent (stays in visual here)       |
| `=`       | Auto-indent selection                        |
| `:`       | Start `:` command on the range               |
| `<C-v>` then `I`/`A` then `<Esc>` | Block insert/append on all rows |

## 5. Registers & Clipboard

| Key       | Action                                      |
| --------- | ------------------------------------------- |
| `"{r}y`   | Yank into register `{r}`                     |
| `"{r}p`   | Paste from register `{r}`                    |
| `"+y` / `"+p` | Yank / paste system clipboard            |
| `"0p`     | Paste last yank (not affected by deletes)    |
| `"_d`     | Delete to black-hole (no register clobber)   |
| `:reg`    | Show all registers                           |

**Note:** `yanky.nvim` augments `y`/`p` with a yank ring — see [§40](#40-yank-ring-yanky).

## 6. Search & Replace

| Key       | Action                                       |
| --------- | -------------------------------------------- |
| `/{pat}`  | Search forward                               |
| `?{pat}`  | Search backward                              |
| `n` / `N` | Next / previous match (normal mode)          |
| `*` / `#` | Search word under cursor fwd / back          |
| `:%s/old/new/g` | Replace in file                        |
| `:%s/old/new/gc` | Replace with confirm                  |
| `<Esc>`   | Clear search highlight                        |
| `<leader>ur` | Redraw / clear hlsearch / update diff      |
| `<leader>sr` | Project-wide find & replace (grug-far)     |

**Note:** in operator-pending/visual mode `n` is a text-object (`nearEoL`), not "next match"
— see [§48](#48-key-precedence-notes).

## 7. Built-in Text Objects

Format: `{operator}{a|i}{object}`. `i` = inside, `a` = around (includes delimiters).

| Object | `i` example | `a` example | Selects                   |
| ------ | ----------- | ----------- | ------------------------- |
| `w`    | `ciw`       | `caw`       | word                      |
| `W`    | `ciW`       | `caW`       | WORD                      |
| `s`    | `cis`       | `cas`       | sentence                  |
| `p`    | `cip`       | `cap`       | paragraph                 |
| `"` `'` `` ` `` | `ci"` | `ca"`     | quotes                    |
| `(` `)` `b` | `cib`   | `cab`       | parentheses               |
| `{` `}` `B` | `ciB`   | `caB`       | braces                    |
| `[` `]` | `ci[`      | `ca[`       | brackets                  |
| `<` `>` | `ci<`      | `ca<`       | angle brackets            |
| `t`    | `cit`       | `cat`       | HTML/JSX tag              |

**This config adds many more** (function, class, value, key, subword, etc.) via mini.ai and
nvim-various-textobjs — see [§24](#24-extra-text-objects--surround).

## 8. Marks, Jumps, Macros, Dot-Repeat

| Key       | Action                                       |
| --------- | -------------------------------------------- |
| `m{a-z}`  | Set local mark                               |
| `` `{a-z} `` | Jump to mark (exact position)             |
| `'{a-z}`  | Jump to mark (line)                          |
| `` `` ``  | Jump back to position before last jump       |
| `<C-o>` / `<C-i>` | Jump list back / forward             |
| `g;` / `g,` | Older / newer change position              |
| `q{a-z}`  | Record macro into register                   |
| `q`       | Stop recording                               |
| `@{a-z}`  | Play macro · `@@` repeat last                |
| `{n}@{a-z}` | Play macro `n` times                       |
| `:%norm @a` | Run macro `a` on every line                |

**Pickers for these:** `<leader>sj` (jumps), `<leader>sm` (marks), `<leader>s"` (registers).

---

# Part II — Config Core (LazyVim)

Keymaps LazyVim provides out of the box (no custom config needed).

## 9. General Editing

| Key       | Action                                       |
| --------- | -------------------------------------------- |
| `<C-s>`   | Save file (normal/insert/visual)             |
| `<A-j>` / `<A-k>` | Move line/selection down / up        |
| `<` / `>` | Indent left/right and stay in visual mode    |
| `gco`     | Add comment line below and insert            |
| `gcO`     | Add comment line above and insert            |
| `gcc`     | Toggle comment current line                  |
| `gc{motion}` | Toggle comment over motion (e.g. `gcap`)  |
| `<leader>fn` | New file                                  |
| `<leader>K` | Peek fold or LSP hover (same as `K`)       |
| `i` `,` `.` `;` (insert) | Add an undo break-point (finer undo) |
| `<leader>l` | Lazy plugin manager                        |
| `<leader>L` | LazyVim changelog                          |
| `<leader>qq` | Quit all                                  |

## 10. Windows & Splits

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` | Move to left/down/up/right window |
| `<C-Up>` / `<C-Down>` | Increase / decrease height  |
| `<C-Left>` / `<C-Right>` | Decrease / increase width |
| `<leader>-` | Split window below                |
| `<leader>\|` | Split window right               |
| `<leader>wd` | Delete window                     |
| `<leader>wm` | Toggle window maximize (zoom)     |
| `<leader>w-` / `<leader>w\|` | Split below / right (under `w`) |
| `<C-w><space>` | Window hydra mode (which-key)   |

## 11. Buffers

This config runs a **single-buffer workflow**: an autocmd sweeps the buffer list back down to
the one file being edited (see §46). Most keys below therefore have nothing to act on in normal
use — navigation runs through `-` (Oil), `<leader><space>` / `<leader>ff`, and the jumplist
(`<C-o>` / `<C-i>`) instead of buffer cycling. They still apply in the cases the sweep spares:
unsaved buffers, splits and diffs, and other tabpages.

`<leader>uB` turns the sweep off when a refactor genuinely wants several files open at once;
turning it back on collapses the list straight away instead of waiting for the next buffer
switch. `:SingleBufferSweep` collapses on demand whether or not the sweep is on — the way to
tidy up after a session restore, which reopens every buffer the session held.

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<S-h>` / `[b` | Previous buffer                 |
| `<S-l>` / `]b` | Next buffer                     |
| `[B` / `]B` | Move buffer left / right          |
| `<leader>bb` / `` <leader>` `` | Switch to other (alternate) buffer |
| `<leader>bd` | Delete buffer (keep window)       |
| `<leader>bD` | Delete buffer and window          |
| `<leader>bo` | Delete other buffers              |
| `<leader>bl` / `<leader>br` | Delete buffers left / right of current |
| `<leader>bp` | Toggle pin buffer                 |
| `<leader>bP` | Delete non-pinned buffers         |
| `<leader>,` | Buffer picker                      |

**Tip:** the bufferline shows pinned buffers and modified (`●`) markers, and is hidden entirely
while the sweep keeps you at one buffer; `incline.nvim` shows the filename floating in each
window's top-right corner.

## 12. Tabs

| Key             | Action          |
| --------------- | --------------- |
| `<leader><tab><tab>` | New tab     |
| `<leader><tab>]` / `<leader><tab>[` | Next / previous tab |
| `<leader><tab>l` / `<leader><tab>f` | Last / first tab |
| `<leader><tab>d` | Close tab      |
| `<leader><tab>o` | Close other tabs |

## 13. UI Toggles

All under `<leader>u`. Most show their on/off state via which-key.

| Key       | Toggles                              |
| --------- | ------------------------------------ |
| `<leader>uf` / `<leader>uF` | Auto-format (global / buffer) |
| `<leader>us` | Spelling                          |
| `<leader>uw` | Word wrap                         |
| `<leader>ul` / `<leader>uL` | Line numbers / relative numbers |
| `<leader>ud` | Diagnostics                       |
| `<leader>uc` | Conceal level                     |
| `<leader>uh` | Inlay hints                       |
| `<leader>uT` | Treesitter highlight              |
| `<leader>ub` | Dark/light background             |
| `<leader>uC` | Pick a colorscheme                |
| `<leader>ug` | Indent guides                     |
| `<leader>uS` | Smooth scroll                     |
| `<leader>ua` | Animations (mini.animate)         |
| `<leader>uD` | Dim inactive                      |
| `<leader>uz` | Zen mode                          |
| `<leader>un` | Dismiss all notifications         |
| `<leader>uG` | Git signs                         |
| `<leader>uA` | Tabline                           |
| `<leader>ui` / `<leader>uI` | Inspect pos / inspect tree (debug) |
| `<leader>up` | Precognition motion hints (custom) |
| `<leader>uB` | Single-buffer sweep (custom) — off keeps several buffers open |
| `<leader>um` | Render-markdown (in markdown files) |

---

# Part III — Finding & Navigating

Powered by `snacks.nvim` picker (LazyVim's default), `flash.nvim`, and `oil.nvim`.

## 14. Pickers (files, grep, everything)

### Quick access

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader><space>` | Find files (root dir)        |
| `<leader>,` | Buffers                            |
| `<leader>/` | Grep (root dir)                    |
| `<leader>:` | Command history                    |
| `<leader>e` | File explorer (snacks)             |
| `<leader>E` | File explorer (cwd)                |

### Files

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader>ff` | Find files (root dir)             |
| `<leader>fF` | Find files (cwd)                  |
| `<leader>fg` | Find git files                    |
| `<leader>fr` | Recent files                      |
| `<leader>fR` | Recent files (cwd)                |
| `<leader>fb` | Buffers                           |
| `<leader>fB` | Buffers (all, incl. unlisted)     |
| `<leader>fc` | Find config file (nvim)           |
| `<leader>fp` | Projects                          |
| `<leader>ft` / `<leader>fT` | Terminal (root / cwd) |
| `<leader>fn` | New file                          |
| `<leader>fo` | Open Oil (float) — custom         |

### Inside the picker

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<C-j>` / `<C-k>` | Next / previous item         |
| `<CR>`    | Confirm / open                      |
| `<C-v>` / `<C-s>` | Open in vsplit / split       |
| `<C-t>`   | Open in new tab                     |
| `<C-/>` or `?` | Show picker keymaps help       |
| `<a-t>`   | Send results to Trouble             |
| `<a-c>`   | Toggle cwd ⇄ root                   |
| `s` / `<a-s>` | Flash within picker results     |
| `<Esc>`   | Close picker                        |

## 15. Search Namespace `<leader>s`

| Key       | Searches                            |
| --------- | ----------------------------------- |
| `<leader>sg` | Grep (root dir)                   |
| `<leader>sG` | Grep (cwd)                        |
| `<leader>sw` | Word/selection (root) — n & v     |
| `<leader>sW` | Word/selection (cwd) — n & v      |
| `<leader>sb` | Lines in current buffer           |
| `<leader>sB` | Grep open buffers                 |
| `<leader>sr` | Search & replace (grug-far)       |
| `<leader>sk` | Keymaps                           |
| `<leader>sh` | Help pages                        |
| `<leader>sm` | Marks                             |
| `<leader>sj` | Jumps                             |
| `<leader>sd` / `<leader>sD` | Diagnostics (all / buffer) |
| `<leader>s"` | Registers                         |
| `<leader>s/` | Search history                    |
| `<leader>sc` / `<leader>sC` | Command history / commands |
| `<leader>sa` | Autocommands                      |
| `<leader>si` | Icons                             |
| `<leader>sH` | Highlight groups                  |
| `<leader>sM` | Man pages                         |
| `<leader>sq` | Quickfix list                     |
| `<leader>sl` | Location list                     |
| `<leader>sR` | Resume last picker                |
| `<leader>su` | Undo tree                         |
| `<leader>st` | Search TODOs (custom → snacks)    |
| `<leader>sT` | TODO/FIX/FIXME                    |
| `<leader>ss` | LSP document symbols              |
| `<leader>sS` | LSP workspace symbols             |
| `<leader>sn` | Noice messages (group)            |

## 16. Flash — Jump Anywhere

`flash.nvim` labels on-screen targets for instant jumps. **Wins over text-objects on `s S r R`
in operator-pending mode** (see [§48](#48-key-precedence-notes)).

| Key       | Action                              |
| --------- | ----------------------------------- |
| `s`       | Flash: type 2 chars, jump to label (n/x/o) |
| `S`       | Flash Treesitter: select expanding nodes |
| `r`       | Remote Flash (operator-pending) — act on a remote target |
| `R`       | Treesitter Search (operator/visual) |
| `<C-s>`   | Toggle Flash while in `/` search    |

**Recipe:** `dr{label}{textobj}` deletes a text object at a far location without moving there.

## 17. Oil — File Explorer

`oil.nvim` edits the filesystem like a buffer. Custom keymaps (`use_default_keymaps=false`).

| Key       | Action                              |
| --------- | ----------------------------------- |
| `-`       | Open parent directory in Oil        |
| `<leader>fo` | Open Oil in a floating window     |

**Inside an Oil buffer:**

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<CR>`    | Open file / enter directory         |
| `<C-v>` / `<C-s>` | Open in vertical / horizontal split |
| `<C-t>`   | Open in new tab                     |
| `<C-p>`   | Preview file                        |
| `-`       | Go to parent directory              |
| `_`       | Open current working directory      |
| `` ` ``   | `cd` to this directory              |
| `~`       | `tcd` (tab-local cd) here           |
| `gs`      | Change sort order                   |
| `gS`      | Refresh git status signs            |
| `gx`      | Open file with external program     |
| `g.`      | Toggle hidden files                 |
| `g\`      | Toggle trash view                   |
| `<C-l>`   | Refresh directory listing           |
| `g?`      | Show Oil help                       |
| `q`       | Close Oil                           |

**Edit the filesystem:** rename a line to rename a file; `dd` a line to delete; `p` to copy;
then `:w` to apply the changes. Create a new file by adding a line with a name.

**Git status:** `oil-git-status.nvim` shows each file's git status as two gutter symbols —
index/staged and working tree, the same pair `git status --short` prints — computed
asynchronously per directory. Only active inside a git repo; requires `signcolumn = "yes:2"`
(set in `oil.lua`). A directory shows `M` if anything inside it changed.

LazyVim renders the gutter through `snacks.statuscolumn`, so the two symbols are placed
either side of the line number: **index on the left, working tree on the right** (the same
slot Gitsigns uses in normal buffers). See §46 for why.

Symbols and colors are customized in `oil.lua` (catppuccin palette, one color per status).
The index column is drawn **bold** so staged and unstaged changes stay distinguishable:

| Symbol | Status | Color |
| ------ | ------ | ----- |
| `+`    | Added | green |
| `~`    | Modified | yellow |
| `-`    | Deleted | red |
| `?`    | Untracked | teal |
| `R`    | Renamed | blue |
| `C`    | Copied | sky |
| `T`    | Type changed | flamingo |
| `!`    | Unmerged (conflict) | peach, bold |
| `·`    | Ignored | overlay0 (dim) |
| (blank) | Unmodified | — |

Override a symbol via the `symbols.index` / `symbols.working_tree` tables, and a color via the
`OilGitStatusIndex*` / `OilGitStatusWorkingTree*` highlight groups (both in `oil.lua`).

**Refreshing:** upstream only recomputes on first render and after an Oil mutation, so signs go
stale after staging or committing elsewhere. This config adds refreshes on Oil buffer re-entry,
on regaining terminal focus (git run in another terminal), and on Neogit/Gitsigns events. To
force one: `gS` inside the buffer, or `:OilGitRefresh` for every open Oil buffer.

**References:**

| Resource | Where |
| -------- | ----- |
| oil.nvim | <https://github.com/stevearc/oil.nvim> · `:help oil` |
| oil-git-status.nvim | <https://github.com/refractalize/oil-git-status.nvim> |
| Config in this repo | `lua/plugins/oil.lua` |
| Sign symbols / colors | `symbols.*` tables and `OilGitStatus*` highlight groups in `oil.lua` |
| Gutter slot routing | `snacks.nvim` `statuscolumn.git.patterns` in `oil.lua` |

## 18. Symbols & Outline

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader>cs` | Symbols outline (aerial)          |
| `<leader>ss` | Document symbols (picker)         |
| `<leader>sS` | Workspace symbols (picker)        |
| `<leader>xs` | Symbols (Trouble) — custom        |

---

# Part IV — Coding

## 19. LSP — Code Intelligence

Active when a language server is attached. Servers configured: `vtsls` (TS/JS),
`basedpyright` + `ruff` (Python), `cssls`, `html`, `emmet_ls`, `tailwindcss`, `jsonls`,
`yamlls`, `dockerls`, `dartls` (via flutter-tools), `lua_ls`.

### Navigation

| Key       | Action                              |
| --------- | ----------------------------------- |
| `gd`      | Go to definition                    |
| `gD`      | Go to declaration                   |
| `gr`      | References                          |
| `gI`      | Go to implementation                |
| `gy`      | Go to type definition               |
| `K`       | Hover documentation (or peek fold — custom) |
| `gK`      | Signature help                      |
| `<C-k>`   | Signature help (insert mode)        |
| `]]` / `[[` | Next / prev reference             |
| `<a-n>` / `<a-p>` | Next / prev reference (alt)   |
| `gai` / `gao` | Incoming / outgoing calls         |

### Actions

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader>ca` | Code action (n/v)                 |
| `<leader>cr` | Rename symbol                     |
| `<leader>cR` | Rename file (+ update imports)    |
| `<leader>cA` | Source action                     |
| `<leader>cc` | Run codelens                      |
| `<leader>cC` | Refresh codelens                  |
| `<leader>cd` | Line diagnostics                  |
| `<leader>cl` | LSP info (attached servers)       |
| `<leader>cm` | Mason (install LSPs/tools)        |

## 20. Completion (blink.cmp)

Sources, in priority order: **LSP** > **Path** > **Snippets** > **Buffer**. Auto-brackets on
function completion, ghost text preview, signature help, auto-show docs.

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<C-space>` | Show menu / toggle documentation  |
| `<CR>`    | Accept selected (or fallback)       |
| `<Tab>`   | Next item / jump snippet forward    |
| `<S-Tab>` | Previous item / jump snippet back   |
| `<C-e>`   | Hide menu                           |
| `<C-b>` / `<C-f>` | Scroll docs up / down         |
| `<C-n>` / `<C-p>` | Next / previous (also works)  |

**Tip:** snippets come from `friendly-snippets` + `awesome-flutter-snippets`. Type a trigger
and `<Tab>` to expand, `<Tab>`/`<S-Tab>` to hop placeholders.

## 21. Diagnostics & Trouble

### Navigate diagnostics

| Key       | Action                              |
| --------- | ----------------------------------- |
| `]d` / `[d` | Next / prev diagnostic (any)      |
| `]e` / `[e` | Next / prev error                 |
| `]w` / `[w` | Next / prev warning               |
| `<leader>cd` | Line diagnostics popup            |
| `<leader>sd` / `<leader>sD` | Diagnostics picker (all / buffer) |

### Trouble (custom keymaps)

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader>xx` | Diagnostics (Trouble)             |
| `<leader>xX` | Buffer diagnostics (Trouble)      |
| `<leader>xs` | Symbols (Trouble)                 |
| `<leader>xl` | LSP defs/refs/... (Trouble, right) |
| `<leader>xL` | Location list (Trouble)           |
| `<leader>xq` | Quickfix (Trouble)                |
| `<leader>xt` | TODOs (Trouble)                   |
| `[q` / `]q` | Previous / next quickfix or Trouble item |

**Quickfix preview:** `nvim-bqf` adds a preview window and fuzzy filtering inside the
quickfix list automatically (no keymap needed; open with `<leader>xq` or `:copen`).

## 22. Formatting & Linting

Formatting via `conform.nvim`; linting via `nvim-lint` (+ ESLint LSP).

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader>cf` | Format buffer / selection         |
| `<leader>uf` / `<leader>uF` | Toggle auto-format (global / buffer) |

**Formatters by filetype:** Prettier for TS/JS/JSX/TSX/CSS/HTML/JSON/YAML/Markdown/GraphQL;
Ruff (`ruff_format` + `ruff_organize_imports`) for Python.

**Format-on-save is ON** by default (toggle with `<leader>uf`). ESLint auto-fixes on save
(`lazyvim_eslint_auto_format = true`). Trailing whitespace is stripped on every save.

**Markdown linting** runs `markdownlint-cli2` (nvim-lint), pointed at a global config
`~/.markdownlint-cli2.yaml` via `lua/plugins/linting.lua` — passed explicitly with `--config`
since the tool otherwise only searches from the file's dir up to cwd and would never find a
home-dir config. Noisy rules like `MD013/line-length` are disabled there, for every project.
Edit `~/.markdownlint-cli2.yaml` to toggle rules; do not edit `linting.lua`.

## 23. Refactoring

Custom keymaps via `refactoring.nvim` under `<leader>r`. Visual-mode extracts operate on the
current selection.

| Key       | Mode | Action                          |
| --------- | ---- | ------------------------------- |
| `<leader>re` | x  | Extract function                |
| `<leader>rf` | x  | Extract function to file        |
| `<leader>rv` | x  | Extract variable                |
| `<leader>rI` | n  | Inline function                 |
| `<leader>ri` | n/x | Inline variable                |
| `<leader>rb` | n  | Extract block                   |
| `<leader>rB` | n  | Extract block to file           |
| `<leader>rs` | n  | Select refactor (menu)          |
| `<leader>rp` | n  | Insert debug print (statement)  |
| `<leader>rP` | n/x | Insert debug print of variable |
| `<leader>rc` | n  | Clean up all debug prints       |

## 24. Extra Text Objects & Surround

### mini.ai text objects

Use with any operator (`d c y v`). Provides next/last variants and treesitter-aware objects.

| Object | `i`/`a` | Selects                              |
| ------ | ------- | ------------------------------------ |
| `f`    | `if` `af` | Function (treesitter)              |
| `c`    | `ic` `ac` | Class (treesitter)                 |
| `o`    | `io` `ao` | Block / conditional / loop         |
| `t`    | `it` `at` | HTML/JSX tag                       |
| `a`    | `ia` `aa` | Function argument                  |
| `b`    | `ib` `ab` | Any bracket `() [] {}`             |
| `q`    | `iq` `aq` | Any quote `" ' \``                 |
| `d`    | `id` `ad` | Digits                             |
| `e`    | `ie` `ae` | Word with case (camelCase part)    |
| `u`    | `iu` `au` | Function call (usage)              |
| `g`    | `ig` `ag` | Whole buffer                       |
| `n`/`l` | —      | `an`/`in` = **next** object; `al`/`il` = **last** object |

### nvim-various-textobjs (active set)

These are the unique objects kept after deduping against mini.ai (verified live). Use with an
operator, e.g. `civ` = change inner value, `yaS` = yank a subword.

| Object | Keys      | Selects                              |
| ------ | --------- | ------------------------------------ |
| Value  | `iv` `av` | Right-hand side of `key: value` / `x = y` |
| Key    | `ik` `ak` | Left-hand side (key/identifier)      |
| Subword | `iS` `aS` | camelCase / snake_case segment      |
| Indent | `ii` `ai` `aI` | Lines at same indent (scope)   |
| Chain  | `im` `am` | Method-chain member (`.foo()`)       |
| URL    | `L`       | Next URL on screen                   |
| Diagnostic | `!`   | Nearest diagnostic range             |
| To closing bracket | `C` | Up to next `)`/`]`/`}`          |
| To quote | `Q`     | Up to next quotation mark            |
| Rest of paragraph | `r` | Cursor to end of paragraph        |
| Rest of indent | `R` | Cursor to end of indent block      |
| Entire buffer | `gG` | Whole file                          |
| Near EoL | `n`     | To last non-whitespace on line (operator/visual) |
| Column | `\|`     | Vertical column down                 |

**Disabled** (so mini.ai owns them): `ao io aq iq a, i, ag ig`.

### mini.surround (custom mappings)

| Key       | Action                              |
| --------- | ----------------------------------- |
| `gsa`     | Add surrounding (visual or `gsa{motion}{char}`) |
| `gsd`     | Delete surrounding                  |
| `gsr`     | Replace surrounding                 |
| `gsf` / `gsF` | Find surrounding right / left   |
| `gsh`     | Highlight surrounding               |
| `gsn`     | Update `n_lines` search range       |

**Examples:** `gsaiw"` wraps a word in quotes · `gsd"` removes quotes · `gsr"'` changes `"`→`'`.

## 25. Treesitter Selection & Motions

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<C-space>` | Start/expand treesitter incremental selection |
| `<BS>`    | Shrink incremental selection        |
| `]f` / `[f` | Next / prev function start        |
| `]F` / `[F` | Next / prev function end          |
| `]c` / `[c` | Next / prev class start           |
| `]C` / `[C` | Next / prev class end             |
| `]a` / `[a` | Next / prev parameter start       |
| `]A` / `[A` | Next / prev parameter end         |

## 26. Multi-Cursor

Custom `multicursor.nvim` mappings.

| Key       | Mode | Action                          |
| --------- | ---- | ------------------------------- |
| `<leader>m` | n/v | Add cursor on word under cursor / selection |
| `<leader>M` | n/v | Add cursors to all matches      |
| `<C-Down>` | n/v | Add cursor on line below         |
| `<C-Up>`   | n/v | Add cursor on line above         |
| `<C-LeftMouse>` | n | Add/remove cursor with mouse   |
| `<Esc>`    | n   | Clear cursors; re-enable if disabled; otherwise clear search highlight |

**Workflow:** `<leader>m` repeatedly to grab each next match, then edit with any normal/insert
command — all cursors act together. `<Esc>` to collapse back to one cursor.

**Note:** this `<Esc>` shadows LazyVim's global `<Esc>` in normal mode, so its no-cursors branch
reproduces it (`:noh` + stop snippet). With no cursors active, `<Esc>` still clears search
highlighting exactly as it does everywhere else — see §48.

## 27. Code Folding

`nvim-ufo` with LSP + treesitter providers (kept over native folding for the peek UX).

| Key       | Action                              |
| --------- | ----------------------------------- |
| `za`      | Toggle fold under cursor            |
| `zR`      | Open all folds                      |
| `zM`      | Close all folds                     |
| `zr`      | Open folds one level (except kinds) |
| `zm`      | Close folds one level               |
| `zo` / `zc` | Open / close fold                 |
| `K`       | **Peek** folded lines under cursor; if not folded, LSP hover (custom) |

Folded lines show a `···  N lines` summary. `foldcolumn` shows fold markers in the gutter.

## 28. Comments & Auto-tags

Native Neovim commenting, enhanced by `ts-comments.nvim` (correct comment strings in embedded
languages like JSX). `nvim-ts-autotag` closes/renames HTML/JSX tags automatically.

| Key       | Action                              |
| --------- | ----------------------------------- |
| `gcc`     | Toggle line comment                 |
| `gbc`     | Toggle block comment                |
| `gc{motion}` | Comment over a motion            |
| `gc` (visual) | Toggle comment on selection     |
| `gco` / `gcO` | New commented line below / above |

---

# Part V — Languages

## 29. TypeScript / JavaScript / React

LSP: `vtsls` (with inlay hints, auto-imports on file move, completeFunctionCalls). Tailwind via
`tailwindcss` LSP + inline color swatches (`nvim-colorizer`). Cryptic TS errors are rewritten
into plain English by `ts-error-translator.nvim`.

### Code actions (TS/JS specific)

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader>co` | Organize imports                  |
| `<leader>cM` | Add missing imports               |
| `<leader>cu` | Remove unused imports             |
| `<leader>cD` | Source actions (menu)             |
| `<leader>cr` | Rename symbol                     |
| `<leader>cR` | Rename file + update imports      |
| `<leader>cf` | Format (Prettier)                 |

### package.json (package-info, custom)

Open a `package.json` to get inline latest-version virtual text, then:

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader>cps` | Show package versions            |
| `<leader>cpu` | Update package on current line    |
| `<leader>cpi` | Install a new package             |
| `<leader>cpd` | Delete package on current line    |
| `<leader>cpc` | Change package version            |

**Tailwind:** class names autocomplete via the LSP; colors render inline. **Auto-tag:** typing
`<div>` auto-inserts `</div>`; renaming one tag renames its pair.

## 30. Python

LSP: `basedpyright` (type checking, inlay hints) + `ruff` (lint + format). Test via
`neotest-python`; debug via `nvim-dap-python` (`debugpy`).

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader>cv` | Select virtual environment (venv-selector) |
| `<leader>cf` | Format (Ruff)                     |
| `<leader>co` | Organize imports (Ruff)           |
| `<leader>dPt` | Debug nearest method (dap-python) |
| `<leader>dPc` | Debug class (dap-python)          |

**venv-selector** auto-detects `.venv`, poetry, conda, and `uv` environments. After selecting,
the LSP and DAP both use that interpreter. Type checking mode is `standard`,
diagnostics scoped to open files for speed.

## 31. Flutter / Dart

`flutter-tools.nvim` manages the Dart LSP, hot reload, devices, and DevTools. All custom under
`<leader>F`. Closing tags, widget guides, and `Color(...)` swatches are shown inline.

### Run & reload

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader>Fr` | Flutter run                       |
| `<leader>Fh` | Hot reload                        |
| `<leader>FR` | Hot restart                       |
| `<leader>Fq` | Quit running app                  |
| `<leader>Fl` | Clear log                         |

### Devices & DevTools

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader>Fd` | Pick device                       |
| `<leader>Fe` | Pick emulator                     |
| `<leader>Ft` | Open DevTools                     |
| `<leader>FT` | Activate DevTools                 |
| `<leader>Fc` | Copy profiler URL                 |
| `<leader>Fo` | Toggle widget outline             |

### Pub / dependencies

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader>Fp` | Pub get                           |
| `<leader>FP` | Pub upgrade                       |
| `<leader>Fa` | Add pub package (pubspec-assist)  |
| `<leader>FA` | Add pub dev package               |

**Testing/debug:** Dart tests run through Neotest (`<leader>t*`, §36) via `neotest-dart`; the
debugger runs via DAP (`<leader>d*`, §37).

## 32. Markdown

`render-markdown.nvim` renders headings/code/tables inline; `markdown-preview.nvim` opens a
live browser preview. `conceallevel=2` hides markup characters. Lint diagnostics come from
`markdownlint-cli2`; noisy rules (e.g. `MD013/line-length`) are turned off via the global
`~/.markdownlint-cli2.yaml` — see §22.

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader>cp` | Toggle markdown browser preview   |
| `<leader>um` | Toggle inline render-markdown     |

---

# Part VI — Git

Three layers: `gitsigns` (inline hunks/blame), `neogit` (full Git UI), `diffview` (side-by-side
diffs), plus snacks git pickers and lazygit.

## 33. Gitsigns — Hunks & Blame

Inline current-line blame is enabled. This config sets gitsigns *options* only (signs, staged
signs, blame delay) and leaves the keymaps to LazyVim, so the full default set is live.

### Hunk navigation

| Key       | Action                              |
| --------- | ----------------------------------- |
| `]h` / `[h` | Next / previous hunk (falls back to `]c` / `[c` inside a diff window) |
| `]H` / `[H` | Last / first hunk                 |

### Stage, reset, inspect

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader>ghs` | Stage hunk — n/v (visual stages just the selected lines) |
| `<leader>ghr` | Reset hunk — n/v (visual resets just the selected lines) |
| `<leader>ghS` | Stage entire buffer              |
| `<leader>ghu` | Undo stage hunk                  |
| `<leader>ghR` | Reset entire buffer              |
| `<leader>ghp` | Preview hunk inline              |
| `<leader>ghb` | Blame line (full)                |
| `<leader>ghB` | Blame entire buffer              |
| `<leader>ghd` | Diff this file                   |
| `<leader>ghD` | Diff against `~`                 |
| `ih`      | Hunk text object (operator/visual: `dih`, `vih`) |
| `<leader>uG` | Toggle git signs                  |

## 34. Neogit & Diffview

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader>gn` | Open Neogit (custom)              |
| `:Neogit` | Open Neogit status                  |
| `:DiffviewOpen` | Open diff view of changes      |
| `:DiffviewFileHistory` | History of current file   |

**Inside the Neogit status buffer:**

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<Tab>`   | Expand/collapse section under cursor |
| `s` / `u` | Stage / unstage item                |
| `S` / `U` | Stage all unstaged / unstage all    |
| `x`       | Discard change                      |
| `c`       | Commit menu (`cc` to commit)        |
| `p`       | Pull menu                           |
| `P`       | Push menu                           |
| `b`       | Branch menu                         |
| `Z`       | Stash menu                          |
| `<CR>`    | Open file at cursor                 |
| `<C-r>`   | Refresh buffer                      |
| `q`       | Close                               |

**Diffview integration is on** — opening a diff from Neogit uses diffview's side-by-side view.

## 35. Git Pickers & Browse

LazyVim + snacks git commands.

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader>gg` | Lazygit (root dir)                |
| `<leader>gG` | Lazygit (cwd)                     |
| `<leader>gb` | Git blame line                    |
| `<leader>gB` | Git browse (open in browser) — n/v |
| `<leader>gY` | Git browse (copy URL) — n/v       |
| `<leader>gf` | Current file history              |
| `<leader>gl` | Git log                           |
| `<leader>gL` | Git log (cwd)                     |
| `<leader>gd` | Git diff (hunks picker)           |
| `<leader>gs` | Git status (picker)               |
| `<leader>gS` | Git stash (picker)                |

---

# Part VII — Run / Test / Debug / Data

## 36. Testing (Neotest)

Adapters: `neotest-vitest` (JS/TS), `neotest-python`, `neotest-dart`. Under `<leader>t`.

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader>tt` | Run all tests in file             |
| `<leader>tT` | Run all test files                |
| `<leader>tr` | Run nearest test                  |
| `<leader>tl` | Run last test                     |
| `<leader>ts` | Toggle summary panel              |
| `<leader>to` | Show output of nearest test       |
| `<leader>tO` | Toggle output panel               |
| `<leader>tS` | Stop running tests                |
| `<leader>tw` | Toggle watch mode                 |
| `<leader>td` | Debug nearest test (via DAP)      |

**Workflow:** `<leader>ts` to open the summary tree, navigate to a test, `r` to run it, `o` to
read its output. `<leader>tw` re-runs on save.

## 37. Debugging (DAP)

`nvim-dap` core + `nvim-dap-ui` + virtual text. Adapters: `js-debug-adapter` (JS/TS),
`debugpy` (Python). Under `<leader>d`.

### Breakpoints & flow

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader>db` | Toggle breakpoint                 |
| `<leader>dB` | Conditional breakpoint            |
| `<leader>dc` | Continue / start                  |
| `<leader>dC` | Run to cursor                     |
| `<leader>di` | Step into                         |
| `<leader>do` | Step out                          |
| `<leader>dO` | Step over                         |
| `<leader>dg` | Go to line (no execute)           |
| `<leader>dj` / `<leader>dk` | Down / up stack frame |
| `<leader>dP` | Pause                             |
| `<leader>dl` | Run last                          |
| `<leader>dt` | Terminate                         |
| `<leader>da` | Run with args                     |

### Inspect

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader>du` | Toggle DAP UI                     |
| `<leader>de` | Evaluate expression (n/v)         |
| `<leader>dr` | Toggle REPL                       |
| `<leader>ds` | Session info                      |
| `<leader>dw` | Widgets (hover/scopes)            |

### Python-specific

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader>dPt` | Debug nearest method              |
| `<leader>dPc` | Debug class                       |

### Profiler (snacks)

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader>dpp` | Toggle profiler                   |
| `<leader>dph` | Toggle profiler highlights        |
| `<leader>dps` | Profiler scratch buffer           |

## 38. HTTP Client (kulala)

Send HTTP requests from `.http` files. Under `<leader>R`. Most keys are filetype-`http` only.

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader>Rs` | Send request under cursor         |
| `<leader>Rr` | Replay last request               |
| `<leader>Ra` | Send all requests in file         |
| `<leader>Rb` | Open scratchpad                   |
| `<leader>Re` | Select environment                |
| `<leader>Ri` | Inspect current request           |
| `<leader>Rn` / `<leader>Rp` | Jump to next / prev request |
| `<leader>Rt` | Toggle headers / body view        |
| `<leader>RS` | Show response stats               |
| `<leader>Rc` | Copy request as cURL              |
| `<leader>RC` | Paste from cURL                   |
| `<leader>Rg` | Download GraphQL schema           |
| `<leader>Rq` | Close response window             |

**Workflow:** open a `.http` file, write `GET https://api...`, put cursor in the block, press
`<leader>Rs`. Use `###` separators between requests; `<leader>Re` switches env files.

## 39. Database (dadbod)

`vim-dadbod` + `vim-dadbod-ui` + completion. Under `<leader>D`.

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader>Du` | Toggle DB UI (drawer)             |
| `<leader>Df` | Find / jump to DB buffer          |
| `<leader>Dr` | Rename DB buffer                  |
| `<leader>Da` | Add a DB connection               |
| `<leader>Dq` | Last query info                   |

**Inside the DBUI drawer:**

| Key       | Action                              |
| --------- | ----------------------------------- |
| `o` / `<CR>` | Expand/collapse / open            |
| `S`       | Open in vertical split              |
| `d`       | Delete buffer or saved query        |
| `R`       | Redraw                              |
| `A`       | Add connection                      |

**Workflow:** `<leader>Du` opens the drawer → expand a connection → open a table to auto-fill a
`SELECT`, or open a query buffer, write SQL, and run with `<leader>S` (dadbod execute). SQL
completion (tables/columns) fires via `vim-dadbod-completion`.

---

# Part VIII — Misc & Productivity

## 40. Yank Ring (yanky)

`yanky.nvim` records a history of yanks and supports paste-cycling.

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader>p` | Open yank history picker          |
| `y` / `p` / `P` | Yank / paste after / before (ring-aware) |
| `]y` / `[y` | Cycle forward / back through ring (after paste) |
| `]p` / `[p` | Paste indented (linewise) below / above |
| `>p` / `<p` | Paste and indent right / left     |
| `=p` / `=P` | Paste and re-indent (filter)      |
| `gp` / `gP` | Paste and leave cursor after text |

**Workflow:** paste with `p`, then immediately `[y` / `]y` to swap in an earlier yank — no need
to remember register names.

## 41. Sessions

`persistence.nvim` auto-saves a session per project directory.

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader>qs` | Restore session for this dir      |
| `<leader>ql` | Restore last session              |
| `<leader>qd` | Stop saving the current session   |
| `<leader>qS` | Select a session                  |
| `<leader>qq` | Quit all                          |

## 42. Terminal

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<C-/>`   | Toggle terminal (root dir)          |
| `<C-_>`   | Toggle terminal (alias)             |
| `<leader>ft` | Terminal (root dir)               |
| `<leader>fT` | Terminal (cwd)                    |
| `<C-h/j/k/l>` | Move to other window (from terminal) |
| `<C-/>` (in term) | Hide terminal                 |

## 43. Notifications & Noice

`noice.nvim` routes the cmdline/messages; `snacks.notifier` shows toasts.

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader>n` | Notification history              |
| `<leader>un` | Dismiss all notifications         |
| `<leader>snl` | Noice: last message              |
| `<leader>snh` | Noice: history                   |
| `<leader>sna` | Noice: all                       |
| `<leader>snd` | Noice: dismiss all               |
| `<leader>snt` | Noice: picker                    |
| `<S-Enter>` (cmdline) | Redirect cmdline to popup   |
| `<C-f>` / `<C-b>` | Scroll noice/LSP popups       |

## 44. Scratch, Profiler & Toggles

| Key       | Action                              |
| --------- | ----------------------------------- |
| `<leader>.` | Toggle scratch buffer             |
| `<leader>S` | Select scratch buffer             |
| `<leader>up` | Toggle precognition motion hints (custom) |
| `<leader>l` | Lazy plugin manager               |
| `<leader>cm` | Mason tool installer              |
| `<localleader>r` | Run current Lua file (in `.lua`) |

---

# Part IX — Reference

## 45. Plugin Catalog

Every installed plugin grouped by purpose. (LazyVim itself plus the imported extras pull in
many of these; deps like `plenary`, `nui`, `nvim-nio`, `promise-async`, `friendly-snippets`,
`mason-*`, `SchemaStore` are omitted from day-to-day use but support the rest.)

### Core / framework

| Plugin | Purpose |
| ------ | ------- |
| `LazyVim` | Base distro: sane defaults, keymaps, plugin specs |
| `lazy.nvim` | Plugin manager (`<leader>l`) |
| `lazydev.nvim` | Lua LSP tuned for Neovim API editing |
| `which-key.nvim` | Popup showing available keys after a prefix |
| `snacks.nvim` | Picker, dashboard, notifier, terminal, scratch, git, scroll, indent, zen |
| `noice.nvim` | Cmdline + messages UI |
| `mini.icons` / `nvim-web-devicons` | File icons |

### Colorscheme / UI

| Plugin | Purpose |
| ------ | ------- |
| `catppuccin` | Active theme (mocha flavour) |
| `lualine.nvim` | Statusline (catppuccin theme) |
| `bufferline.nvim` | Buffer tabs at top; auto-hidden at one buffer (see §11) |
| `incline.nvim` | Floating filename per window |
| `nvim-colorizer.lua` | Inline color swatches (catgoose fork; CSS/Tailwind) |
| `colorful-winsep.nvim` | Window separator highlight |
| `mini.animate` | Scroll/resize/cursor animations |
| `edgy.nvim` | Manage sidebar/bottom window layout |
| `precognition.nvim` | Inline motion hints (toggle `<leader>up`) |
| `render-markdown.nvim` | Inline markdown rendering |

### Editing

| Plugin | Purpose |
| ------ | ------- |
| `mini.ai` | Extended text objects (function/class/arg/...) |
| `mini.pairs` | Auto-close brackets/quotes |
| `mini.surround` | Add/change/delete surroundings (`gs*`) |
| `nvim-various-textobjs` | Value/key/subword/url/... text objects |
| `nvim-treesitter-textobjects` | Function/class/param motions (`]f` `]c` `]a`) |
| `nvim-ts-autotag` | Auto close/rename HTML/JSX tags |
| `ts-comments.nvim` | Correct comment strings in embedded langs |
| `nvim-ufo` | Modern folding with peek (`K`) |
| `flash.nvim` | 2-char jump motions (`s`, `S`) |
| `multicursor.nvim` | Multiple cursors (`<leader>m`) |
| `refactoring.nvim` | Extract/inline/debug-print (`<leader>r`) |
| `yanky.nvim` | Yank ring + paste cycling |
| `grug-far.nvim` | Project-wide find & replace (`<leader>sr`) |
| `nvim-bqf` | Better quickfix with preview |
| `todo-comments.nvim` | Highlight + search TODO/FIX/HACK |
| `persistence.nvim` | Per-project session save/restore |

### LSP / completion / languages

| Plugin | Purpose |
| ------ | ------- |
| `nvim-lspconfig` | LSP server configs |
| `mason.nvim` (+ `mason-lspconfig`, `mason-nvim-dap`) | Install LSPs/DAPs/tools |
| `blink.cmp` | Completion engine |
| `conform.nvim` | Formatting (Prettier, Ruff) |
| `nvim-lint` | Linting (ESLint, markdownlint-cli2) |
| `nvim-treesitter` | Syntax/indent/folds via parsers |
| `ts-error-translator.nvim` | Plain-English TS errors |
| `package-info.nvim` | package.json version management |
| `flutter-tools.nvim` | Dart/Flutter LSP, reload, devices |
| `pubspec-assist.nvim` | Add Dart pub packages |
| `awesome-flutter-snippets` | Flutter snippets |
| `venv-selector.nvim` | Python virtualenv picker |
| `aerial.nvim` | Symbol outline |

### Git

| Plugin | Purpose |
| ------ | ------- |
| `gitsigns.nvim` | Inline hunks, blame, stage/reset |
| `neogit` | Full Git UI (`<leader>gn`) |
| `diffview.nvim` | Side-by-side diffs & file history |

### Test / debug / data

| Plugin | Purpose |
| ------ | ------- |
| `neotest` (+ `-vitest`, `-python`, `-dart`) | Test runner |
| `nvim-dap` (+ `-ui`, `nvim-dap-virtual-text`, `-python`) | Debugger; virtual-text shows variable values inline |
| `kulala.nvim` | HTTP/REST client (`<leader>R`) |
| `vim-dadbod` (+ `-ui`, `-completion`) | Database client (`<leader>D`) |

### File management

| Plugin | Purpose |
| ------ | ------- |
| `oil.nvim` | Edit the filesystem as a buffer (`-`) |
| `oil-git-status.nvim` | Git status sign columns inside Oil buffers |

## 46. Config Behaviors

Non-keymap behaviors baked into this config.

### Autocommands

| Behavior | Detail |
| -------- | ------ |
| Trim trailing whitespace | Stripped on every `:w`, except in markdown (two trailing spaces are a hard line break) and in non-file buffers (oil, terminal, quickfix). Uses `keeppatterns` so the search register is untouched |
| Auto-reload files | Files changed outside nvim reload on focus/buffer-enter |
| Yank highlight | Yanked text flashes (IncSearch hl) for 200ms |
| Single-buffer sweep | On entering a file, every **other** file buffer is `:bdelete`d, so the list stays at one (see §11). Spared: unsaved buffers, anything visible in a window (splits, diffs, other tabpages), and non-file buffers (oil `acwrite` listings, terminals, quickfix). Undo survives — `undofile` is on, so reopening a file restores its history. Gated on `vim.g.single_buffer_enabled`: `<leader>uB` toggles it, `:SingleBufferSweep` collapses on demand regardless |
| Oil git status refresh | Oil signs recompute on buffer re-entry, `FocusGained`, and Neogit/Gitsigns events (see §17) |

### Editor options

| Option | Value / effect |
| ------ | -------------- |
| `scrolloff` / `sidescrolloff` | `8` — keep context around cursor |
| `conceallevel` | `2` — hide markup (markdown/links) |
| `cursorline` | on — highlight current line |
| `termguicolors` | on — 24-bit color |
| `pumblend` / `winblend` | `0` — no Neovim-side blending, so floats take the terminal background cleanly (catppuccin `transparent_background` is on) |

### Plugin management

| Item | Detail |
| ---- | ------ |
| Extras | Declared **only** in `lazyvim.json`, which is what `:LazyExtras` reads and writes. `lua/config/lazy.lua` imports `lazyvim.plugins` (which pulls those in) plus the local `plugins` dir — it lists no extras of its own, so the two can no longer drift |
| Lockfile | `lazy-lock.json` pins every plugin; `:Lazy update` / `:Lazy restore` |

### Formatting / linting

| Behavior | Detail |
| -------- | ------ |
| Format on save | On (conform). Toggle with `<leader>uf` / `<leader>uF` |
| ESLint auto-fix on save | On (`lazyvim_eslint_auto_format = true`) |
| Python LSP | `basedpyright` + `ruff` (set via `lazyvim_python_lsp`) |
| Markdown lint rules | `markdownlint-cli2` reads `.markdownlint-cli2.yaml` from this repo (MD013, MD060, MD036, MD025 off); wired via `--config` in `lua/plugins/linting.lua`. `~/.markdownlint-cli2.yaml` symlinks to it for CLI use |

### Appearance

| Item | Detail |
| ---- | ------ |
| Theme | `catppuccin` (mocha flavour) |
| Transparency | On — `transparent_background` and transparent floats; the terminal background shows through |
| Dart colour swatches | `Color(...)` literals render as a `■` swatch via Neovim's native `vim.lsp.document_color` (flutter-tools' own `lsp.color` is deprecated on 0.12+) |
| Dashboard | Sober `JTNOVELLIS` ANSI-shadow wordmark (snacks dashboard) |
| Statusline/bufferline | Themed via catppuccin's native lualine/bufferline integrations |
| Bufferline auto-hide | `always_show_bufferline = false` — with the single-buffer sweep the tab bar would be a permanent one-entry strip, so it hides at one buffer and reappears whenever a second survives the sweep |
| Oil git status colors | Per-status catppuccin colors, re-applied on `ColorScheme` (see §17) |
| Oil gutter slot routing | `snacks.statuscolumn` keeps only the first sign per type and reserves its right slot for fold/git signs. Oil emits two same-type signs, so the working-tree one was dropped and the gutter looked empty. `statuscolumn.git.patterns` gains `OilGitStatusWorkingTree` so it is typed as a git sign and lands on the right |

## 47. Workflow Walkthroughs

### Debug a TypeScript / Vitest test

1. Open the test file. `<leader>tt` runs the file; `<leader>tr` runs the nearest test.
2. For a failing test, set a breakpoint on a line with `<leader>db`.
3. `<leader>td` debugs the nearest test (launches `js-debug-adapter`).
4. `<leader>du` opens the DAP UI. Step with `<leader>dO` (over) / `<leader>di` (into).
5. Inspect a variable: select it and `<leader>de`. Stop with `<leader>dt`.

### Debug Python

1. Select the interpreter once with `<leader>cv` (venv-selector).
2. `<leader>db` to set breakpoints. `<leader>dPt` debugs the nearest method, `<leader>dPc` a class.
3. Use the same step/inspect keys as above.

### Git review loop

1. `]h` / `[h` to walk hunks; `<leader>ghp` previews, `<leader>ghs` stages, `<leader>ghr` resets.
2. `<leader>gn` opens Neogit for a full view; stage with `s`, commit with `cc`.
3. For a thorough diff, `:DiffviewOpen`; browse file history with `<leader>gf`.
4. Quick terminal Git: `<leader>gg` (lazygit).

### Flutter hot-reload dev loop

1. `<leader>Fd` pick a device (or `<leader>Fe` an emulator).
2. `<leader>Fr` to run. Edit code, save → `<leader>Fh` hot reload (or `<leader>FR` restart).
3. `<leader>Ft` opens DevTools; `<leader>Fo` toggles the widget outline.

### HTTP request with kulala

1. Create `requests.http`. Write `GET https://api.example.com/users` (blank line, then headers/body).
2. Cursor in the block → `<leader>Rs` to send. `<leader>Rt` toggles header/body view.
3. Separate multiple requests with `###`. Switch env with `<leader>Re`.

### Database query with dadbod

1. `<leader>Du` opens the drawer; `<leader>Da` to add a connection URL.
2. Expand the connection → open a table (auto `SELECT`) or a new query buffer.
3. Write SQL (completion via dadbod-completion) → `<leader>S` to execute.

### Refactor + rename flow

1. Visually select an expression → `<leader>rv` extract variable, or `<leader>re` extract function.
2. Rename a symbol everywhere with `<leader>cr`; rename the file (updating imports) with `<leader>cR`.
3. For TS, clean imports with `<leader>co` / `<leader>cu`.

## 48. Key Precedence Notes

Some keys are claimed by multiple plugins. These are the **verified winners** (probed live),
so you know what actually fires:

| Key | Normal | Operator-pending (`d`/`y`/`c`) | Visual |
| --- | ------ | ------------------------------ | ------ |
| `s` | Flash jump | Flash | Flash |
| `S` | Flash Treesitter | Flash Treesitter | Flash Treesitter |
| `r` | replace char (builtin) | **Remote Flash** | `restOfParagraph` text obj |
| `R` | Replace mode (builtin) | **Treesitter Search** | Treesitter Search |
| `n` | next search match | `nearEoL` text obj | `nearEoL` text obj |
| `an`/`in` | — | mini.ai **next** object | mini.ai next object |
| `<Esc>` | multicursor (falls back to LazyVim clear-hlsearch) | — | — |

Notes:

- Because `s`/`S` are Flash, use `cl` for the old "substitute char" and `cc` for "substitute line".
- In normal mode `n`/`N` still cycle search matches as usual; the text-object meaning of `n`
  only applies after an operator or in visual mode.
- The various-textobjs keys `ao io aq iq a, i, ag ig` are intentionally **disabled** so mini.ai
  owns brackets/quotes/argument and the `g` buffer object.
- `<Esc>` in normal mode belongs to multicursor, which shadows LazyVim's global `<Esc>`. Its
  no-cursors branch re-runs LazyVim's behavior (`:noh` + stop snippet), so search highlighting
  still clears. Insert and select mode `<Esc>` are untouched and remain LazyVim's.

## 49. Vim Power Combos

High-leverage combinations worth memorizing.

| Combo     | Effect                                          |
| --------- | ----------------------------------------------- |
| `ciw`     | Change inner word                               |
| `ci"` / `ci(` / `cit` | Change inside quotes / parens / tag |
| `civ` / `cak` | Change a config value / key (various-textobjs) |
| `daf` / `yif` | Delete a function / yank its body (mini.ai) |
| `vaf` `=` | Select function and re-indent it                |
| `dap`     | Delete a paragraph                              |
| `gsaiw"`  | Surround word in quotes                         |
| `gsd"`    | Delete surrounding quotes                       |
| `dr{label}iw` | Flash-remote delete a word elsewhere, stay put |
| `cs` then `<C-space>` | Expand treesitter selection then act |
| `<leader>m` ×N → `c` | Multi-cursor change all matches    |
| `:%s/\<old\>/new/g` | Replace whole-word across file        |
| `qa ... q` then `@a` / `99@a` | Record macro, replay N times  |
| `gv`      | Reselect last visual block                      |
| `>p`      | Paste a block and shift it right                |
| `]h` `<leader>ghs` | Jump to next hunk and stage it         |
| `<C-o>` / `<C-i>` | Walk back/forward through jump history   |

---

*Generated for this config. Discover anything not listed with `<leader>sk` (search keymaps) or
`<leader>?` (which-key). Re-run after config changes to keep this manual in sync.*
