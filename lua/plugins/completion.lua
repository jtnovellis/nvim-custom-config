return {
  {
    "saghen/blink.cmp",
    opts = {
      completion = {
        accept = {
          auto_brackets = { enabled = true },
        },
        menu = {
          border = "rounded",
          draw = {
            treesitter = { "lsp" },
            columns = {
              { "kind_icon" },
              { "label", "label_description", gap = 1 },
              { "source_name" },
            },
          },
        },
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 100,
          window = {
            border = "rounded",
          },
        },
        ghost_text = { enabled = true },
      },
      signature = {
        enabled = true,
        window = {
          border = "rounded",
        },
      },
      sources = {
        -- No `default` list here: lazy.nvim *concatenates* list-valued opts, so
        -- restating LazyVim's default produced
        -- { lsp, path, snippets, buffer, lsp, path, snippets, buffer } and every
        -- source got registered twice. Tune the providers instead.
        providers = {
          lsp = {
            name = "LSP",
            fallbacks = { "buffer" },
            score_offset = 10,
          },
          path = {
            name = "Path",
            score_offset = 5,
          },
          snippets = {
            name = "Snippets",
            score_offset = 3,
          },
          buffer = {
            name = "Buffer",
            score_offset = -3,
            min_keyword_length = 3,
          },
        },
      },
      keymap = {
        preset = "default",
        ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
        ["<C-e>"] = { "hide" },
        ["<CR>"] = { "accept", "fallback" },
        ["<Tab>"] = { "snippet_forward", "select_next", "fallback" },
        ["<S-Tab>"] = { "snippet_backward", "select_prev", "fallback" },
        ["<C-b>"] = { "scroll_documentation_up", "fallback" },
        ["<C-f>"] = { "scroll_documentation_down", "fallback" },
      },
    },
  },
}
