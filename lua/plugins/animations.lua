-- Animations, split by responsibility so nothing fights:
--   cursor trail ......... smear-cursor.nvim  (LazyVim extra, tuned here)
--   scrolling ............ snacks.scroll       (re-enabled; the mini-animate extra turns it off)
--   indent scope ......... snacks.indent       (animated scope guide)
--   window open/close/resize .. mini.animate  (scroll + cursor disabled)
--   yank/paste/undo/redo/search .. tiny-glimmer.nvim
--   cursor color per mode ......... config/mode_colors.lua
-- <leader>uM toggles all motion effects at once ("Motion FX").

local BASE = "#1e1e2e" -- catppuccin mocha base, used where plugins need a real bg to blend against

--- tiny-glimmer's API only *animates*; it doesn't perform the action. Start the
--- animation (it watches for the change / cursor move), then feed the real keys,
--- preserving count and (optionally) register. Mirrors tiny-glimmer's own hijack.
---@param anim string tiny-glimmer API function
---@param keys string|fun():string
---@param use_register? boolean
local function glimmer(anim, keys, use_register)
  return function()
    local seq = type(keys) == "function" and keys() or keys --[[@as string]]
    seq = vim.api.nvim_replace_termcodes(seq, true, false, true)
    if use_register then
      seq = '"' .. vim.v.register .. seq
    end
    if vim.v.count > 0 then
      seq = vim.v.count .. seq
    end
    if vim.fn.reg_executing() == "" then
      pcall(require("tiny-glimmer")[anim])
    end
    vim.api.nvim_feedkeys(seq, "n", false)
  end
end

-- Same as LazyVim's n/N: always search in the "natural" direction and open folds (zv)
local function search_key(forward)
  return function()
    local key = (vim.v.searchforward == 1) == forward and "n" or "N"
    return key .. "zv"
  end
end

return {
  -- Cursor smear
  {
    "sphamba/smear-cursor.nvim",
    opts = {
      cursor_color = "#b4befe", -- overridden per mode by config/mode_colors.lua
      transparent_bg_fallback_color = BASE,
      stiffness = 0.8,
      trailing_stiffness = 0.6,
      stiffness_insert_mode = 0.7,
      trailing_stiffness_insert_mode = 0.7,
      damping = 0.95,
      damping_insert_mode = 0.95,
      distance_stop_animating = 0.5,
      time_interval = 7,
      never_draw_over_target = true,
      hide_target_hack = true,
      smear_insert_mode = true,
      smear_between_buffers = true,
      smear_between_neighbor_lines = true,
    },
  },

  -- Smooth scrolling + animated indent scope + global animation defaults
  {
    "snacks.nvim",
    opts = {
      animate = {
        fps = 120,
        easing = "outQuad",
      },
      scroll = {
        enabled = true,
        animate = {
          duration = { step = 10, total = 200 },
          easing = "outQuad",
        },
        animate_repeat = {
          delay = 100,
          duration = { step = 5, total = 50 },
          easing = "linear",
        },
      },
      indent = {
        animate = {
          style = "up_down",
          easing = "outQuad",
          duration = { step = 15, total = 350 },
        },
      },
      dim = {
        animate = {
          easing = "outCubic",
          duration = { step = 15, total = 300 },
        },
      },
    },
  },

  -- Window open / close / resize only (scroll -> snacks, cursor -> smear)
  {
    "nvim-mini/mini.animate",
    opts = function(_, opts)
      local animate = require("mini.animate")
      return vim.tbl_deep_extend("force", opts, {
        cursor = { enable = false },
        scroll = { enable = false },
        resize = {
          enable = true,
          timing = animate.gen_timing.cubic({ easing = "out", duration = 120, unit = "total" }),
        },
        open = {
          enable = true,
          timing = animate.gen_timing.cubic({ easing = "out", duration = 180, unit = "total" }),
          winconfig = animate.gen_winconfig.wipe({ direction = "from_edge" }),
          winblend = animate.gen_winblend.linear({ from = 60, to = 100 }),
        },
        close = {
          enable = true,
          timing = animate.gen_timing.cubic({ easing = "out", duration = 180, unit = "total" }),
          winconfig = animate.gen_winconfig.wipe({ direction = "to_edge" }),
          winblend = animate.gen_winblend.linear({ from = 60, to = 100 }),
        },
      })
    end,
  },

  -- Yank / paste / undo / redo / search flashes
  {
    "rachartier/tiny-glimmer.nvim",
    event = "VeryLazy",
    -- Declared here (not auto-mapped) so LazyVim's safe_keymap_set leaves n/N alone.
    keys = {
      { "n", glimmer("search_next", search_key(true)), desc = "Next Search Result" },
      { "N", glimmer("search_prev", search_key(false)), desc = "Prev Search Result" },
      { "p", glimmer("paste", "p", true), desc = "Paste" },
      { "P", glimmer("Paste", "P", true), desc = "Paste Before" },
      { "u", glimmer("undo", "u"), desc = "Undo" },
      { "<C-r>", glimmer("redo", "<C-r>"), desc = "Redo" },
    },
    opts = {
      enabled = true,
      transparency_color = BASE,
      refresh_interval_ms = 8,
      hijack_ft_disabled = { "alpha", "snacks_dashboard" },
      overwrite = {
        auto_map = false,
        yank = { enabled = true, default_animation = "fade" },
        search = { enabled = true, default_animation = "pulse" },
        paste = { enabled = true, default_animation = "reverse_fade" },
        undo = {
          enabled = true,
          default_animation = {
            name = "fade",
            settings = { from_color = "DiffDelete", max_duration = 400, min_duration = 400 },
          },
        },
        redo = {
          enabled = true,
          default_animation = {
            name = "fade",
            settings = { from_color = "DiffAdd", max_duration = 400, min_duration = 400 },
          },
        },
      },
    },
  },

  -- <leader>uM: toggle every motion effect together (e.g. while screen-sharing)
  {
    "LazyVim/LazyVim",
    keys = {
      {
        "<leader>uM",
        function()
          local on = not vim.g.jt_motion_fx_disabled
          vim.g.jt_motion_fx_disabled = on
          local enable = not on
          vim.g.minianimate_disable = not enable
          vim.g.snacks_scroll = enable
          pcall(function()
            require("smear_cursor").enabled = enable
          end)
          pcall(function()
            require("tiny-glimmer")[enable and "enable" or "disable"]()
          end)
          vim.notify(
            "Motion FX " .. (enable and "enabled" or "disabled"),
            vim.log.levels.INFO,
            { title = "Animations" }
          )
        end,
        desc = "Toggle Motion FX (all animations)",
      },
    },
  },
}
