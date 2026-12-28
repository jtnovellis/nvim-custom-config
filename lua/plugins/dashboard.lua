-- JTNOVELLIS dashboard header.
local header = {
  [[     ██╗████████╗███╗   ██╗ ██████╗ ██╗   ██╗███████╗██╗     ██╗     ██╗███████╗]],
  [[     ██║╚══██╔══╝████╗  ██║██╔═══██╗██║   ██║██╔════╝██║     ██║     ██║██╔════╝]],
  [[     ██║   ██║   ██╔██╗ ██║██║   ██║██║   ██║█████╗  ██║     ██║     ██║███████╗]],
  [[██   ██║   ██║   ██║╚██╗██║██║   ██║╚██╗ ██╔╝██╔══╝  ██║     ██║     ██║╚════██║]],
  [[╚█████╔╝   ██║   ██║ ╚████║╚██████╔╝ ╚████╔╝ ███████╗███████╗███████╗██║███████║]],
  [[ ╚════╝    ╚═╝   ╚═╝  ╚═══╝ ╚═════╝   ╚═══╝  ╚══════╝╚══════╝╚══════╝╚═╝╚══════╝]],
}

local function set_header_hl()
  vim.api.nvim_set_hl(0, "JTDashboardHeader", { fg = "#FFFFFF", bold = true })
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
          text = { { line, hl = "JTDashboardHeader" } },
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
