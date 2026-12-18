-- JTNOVELLIS dashboard header with a Catppuccin Mocha gradient (one color per line).
local header = {
  [[     ██╗████████╗███╗   ██╗ ██████╗ ██╗   ██╗███████╗██╗     ██╗     ██╗███████╗]],
  [[     ██║╚══██╔══╝████╗  ██║██╔═══██╗██║   ██║██╔════╝██║     ██║     ██║██╔════╝]],
  [[     ██║   ██║   ██╔██╗ ██║██║   ██║██║   ██║█████╗  ██║     ██║     ██║███████╗]],
  [[██   ██║   ██║   ██║╚██╗██║██║   ██║╚██╗ ██╔╝██╔══╝  ██║     ██║     ██║╚════██║]],
  [[╚█████╔╝   ██║   ██║ ╚████║╚██████╔╝ ╚████╔╝ ███████╗███████╗███████╗██║███████║]],
  [[ ╚════╝    ╚═╝   ╚═╝  ╚═══╝ ╚═════╝   ╚═══╝  ╚══════╝╚══════╝╚══════╝╚═╝╚══════╝]],
}

local gradient = { "mauve", "pink", "flamingo", "peach", "yellow", "green" }

local function set_header_hl()
  local ok, palettes = pcall(require, "catppuccin.palettes")
  if not ok then
    return
  end
  local p = palettes.get_palette("mocha")
  for i, name in ipairs(gradient) do
    vim.api.nvim_set_hl(0, "JTDashboardHeader" .. i, { fg = p[name], bold = true })
  end
end

return {
  {
    "snacks.nvim",
    opts = function(_, opts)
      set_header_hl()
      vim.api.nvim_create_autocmd("ColorScheme", {
        group = vim.api.nvim_create_augroup("jt_dashboard_header", { clear = true }),
        callback = set_header_hl,
      })

      local sections = {}
      for i, line in ipairs(header) do
        sections[#sections + 1] = {
          text = { { line, hl = "JTDashboardHeader" .. i } },
          align = "center",
          padding = i == #header and 2 or 0,
        }
      end
      vim.list_extend(sections, {
        { section = "keys", gap = 1, padding = 1 },
        { section = "startup" },
      })

      opts.dashboard = opts.dashboard or {}
      opts.dashboard.sections = sections
    end,
  },
}
