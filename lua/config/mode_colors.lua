-- Mode-colored cursor, cursorline and smear trail. Colors come from the catppuccin palette,
-- which plugins/colorscheme.lua overrides with Geist.
-- Small replacement for modes.nvim (archived), built to cooperate with smear-cursor.nvim.
local M = {}

---@type table<string, string> mode kind -> catppuccin palette key
M.accents = {
  normal = "lavender",
  insert = "green",
  visual = "mauve",
  replace = "red",
  command = "yellow",
}

local cursor_groups = {
  normal = "CursorNormal",
  insert = "CursorInsert",
  visual = "CursorVisual",
  replace = "CursorReplace",
  command = "CursorCommand",
}

---@param mode string
---@return string
local function kind(mode)
  local c = mode:sub(1, 1)
  if c == "i" or c == "t" then
    return "insert"
  elseif c == "v" or c == "V" or c == "\22" or c == "s" or c == "S" or c == "\19" then
    return "visual"
  elseif c == "R" then
    return "replace"
  elseif c == "c" then
    return "command"
  end
  return "normal"
end

local function palette()
  local ok, palettes = pcall(require, "catppuccin.palettes")
  if not ok then
    return nil
  end
  return palettes.get_palette("mocha")
end

local function blend(fg, bg, alpha)
  local ok, colors = pcall(require, "catppuccin.utils.colors")
  if ok then
    return colors.blend(fg, bg, alpha)
  end
  return bg
end

local function set_cursor_groups()
  local p = palette()
  if not p then
    return
  end
  for k, group in pairs(cursor_groups) do
    vim.api.nvim_set_hl(0, group, { fg = p.base, bg = p[M.accents[k]] })
  end
end

local function apply(mode)
  local p = palette()
  if not p then
    return
  end
  local color = p[M.accents[kind(mode)]]
  vim.api.nvim_set_hl(0, "CursorLine", { bg = blend(color, p.base, 0.12) })
  vim.api.nvim_set_hl(0, "CursorLineNr", { fg = color, bold = true })
  local ok, smear = pcall(require, "smear_cursor")
  if ok and type(smear) == "table" then
    smear.cursor_color = color
  end
end

function M.setup()
  local group = vim.api.nvim_create_augroup("jt_mode_colors", { clear = true })
  vim.api.nvim_create_autocmd("ColorScheme", {
    group = group,
    callback = function()
      set_cursor_groups()
      apply(vim.api.nvim_get_mode().mode)
    end,
  })
  vim.api.nvim_create_autocmd("ModeChanged", {
    group = group,
    callback = function()
      apply(vim.v.event.new_mode or vim.api.nvim_get_mode().mode)
    end,
  })
  set_cursor_groups()
  apply(vim.api.nvim_get_mode().mode)
end

return M
