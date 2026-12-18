-- Stack-specific language tweaks on top of the LazyVim lang extras.

-- CloudFormation / SAM intrinsic-function tags, so yamlls doesn't flag them as errors.
local cfn_tags = {
  "!And sequence",
  "!Base64 scalar",
  "!Cidr sequence",
  "!Condition scalar",
  "!Equals sequence",
  "!FindInMap sequence",
  "!GetAtt scalar",
  "!GetAtt sequence",
  "!GetAZs scalar",
  "!ImportValue scalar",
  "!ImportValue mapping",
  "!If sequence",
  "!Join sequence",
  "!Not sequence",
  "!Or sequence",
  "!Ref scalar",
  "!Select sequence",
  "!Split sequence",
  "!Sub scalar",
  "!Sub sequence",
  "!Transform mapping",
}

---@param bufnr integer
local function is_cloudformation(bufnr)
  local lines = vim.api.nvim_buf_get_lines(bufnr, 0, math.min(200, vim.api.nvim_buf_line_count(bufnr)), false)
  for _, line in ipairs(lines) do
    if line:find("AWSTemplateFormatVersion", 1, true) or line:find("AWS::", 1, true) then
      return true
    end
  end
  return false
end

---@param root string
---@param needle string
local function package_json_has(root, needle)
  local f = io.open(root .. "/package.json", "r")
  if not f then
    return false
  end
  local content = f:read("*a")
  f:close()
  return content:find('"' .. needle .. '"', 1, true) ~= nil
end

return {
  -- AWS: CloudFormation tags in yamlls
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        yamlls = {
          settings = {
            yaml = {
              customTags = cfn_tags,
            },
          },
        },
      },
    },
  },

  -- AWS: cfn-lint, only on buffers that look like CloudFormation/SAM templates
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "cfn-lint" } },
  },
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters_by_ft = {
        yaml = { "cfn_lint" },
        json = { "cfn_lint" },
      },
      linters = {
        cfn_lint = {
          condition = function(ctx)
            local bufnr = vim.fn.bufnr(ctx.filename)
            return bufnr ~= -1 and is_cloudformation(bufnr)
          end,
        },
      },
    },
  },

  -- Tests: Vitest, Jest and bun test
  {
    "nvim-neotest/neotest",
    dependencies = {
      "marilari88/neotest-vitest",
      "nvim-neotest/neotest-jest",
      "arthur944/neotest-bun",
    },
    opts = function(_, opts)
      opts.adapters = opts.adapters or {}
      table.insert(opts.adapters, require("neotest-vitest"))
      table.insert(
        opts.adapters,
        require("neotest-jest")({
          jestCommand = "npx jest",
          cwd = function()
            return vim.fn.getcwd()
          end,
        })
      )
      -- bun adapter: only for projects that use `bun test` (not vitest/jest)
      local bun = require("neotest-bun")
      local is_test_file = bun.is_test_file
      bun.is_test_file = function(file_path)
        local root = vim.fs.root(file_path, { "bun.lock", "bun.lockb" })
        if not root or package_json_has(root, "vitest") or package_json_has(root, "jest") then
          return false
        end
        return is_test_file(file_path)
      end
      table.insert(opts.adapters, bun)
    end,
  },
}
