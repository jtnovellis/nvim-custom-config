-- Daily auto-update of plugins, Mason tools and treesitter parsers.
--
-- lazy.nvim's checker decides when: after one of its checks, if the last update is older than
-- INTERVAL, a detached headless Neovim does the work. Quitting the editor (think `git commit`)
-- can't interrupt it, and the outcome is shown when it finishes or on the next start.
--
--   :AutoUpdate ........... update now (also resumes after a rollback)
--   :AutoUpdateRollback ... restore plugins to how they were before an update, and pause
local M = {}

local INTERVAL = 24 * 60 * 60
local TIMEOUT = 15 * 60 -- the worker gives up after this
local KEEP_SNAPSHOTS = 10

local dir = vim.fn.stdpath("state") .. "/autoupdate"
local state_file = dir .. "/state.json"
local log_file = dir .. "/log"
local snapshot_dir = dir .. "/snapshots"

---@class jt.AutoUpdateResult
---@field plugins string[]
---@field tools string[]
---@field errors string[]

---@class jt.AutoUpdateState
---@field last_update? integer
---@field started_at? integer set while a worker is running
---@field paused? boolean
---@field result? jt.AutoUpdateResult not shown to the user yet

---@param path string
---@return string?
local function read_file(path)
  local f = io.open(path, "r")
  if not f then
    return nil
  end
  local content = f:read("*a")
  f:close()
  return content
end

---@param path string
---@param content string
local function write_file(path, content)
  vim.fn.mkdir(vim.fs.dirname(path), "p")
  -- rename is atomic, so another instance never reads half a file
  local tmp = path .. "." .. vim.fn.getpid()
  local f = assert(io.open(tmp, "w"))
  f:write(content)
  f:close()
  assert(vim.uv.fs_rename(tmp, path))
end

---@return jt.AutoUpdateState
local function read_state()
  local ok, state = pcall(vim.json.decode, read_file(state_file) or "")
  return ok and type(state) == "table" and state or {}
end

---@param change fun(state: jt.AutoUpdateState)
local function update_state(change)
  local state = read_state()
  change(state)
  write_file(state_file, vim.json.encode(state))
end

---@param state jt.AutoUpdateState
local function is_running(state)
  return state.started_at ~= nil and os.time() - state.started_at < TIMEOUT + 60
end

---@param msg string
---@param level? integer
local function notify(msg, level)
  vim.notify(msg, level or vim.log.levels.INFO, { title = "Auto-update" })
end

local function log_hint()
  return "Details: " .. vim.fn.fnamemodify(log_file, ":~")
end

---@param n integer
---@param noun string
local function count(n, noun)
  return ("%d %s%s"):format(n, noun, n == 1 and "" or "s")
end

--- Show the outcome of the last update, once.
---@param verbose? boolean also say so when nothing changed
local function report(verbose)
  local result = read_state().result
  if not result then
    return
  end
  update_state(function(state)
    state.result = nil
  end)

  local updated, lines = {}, {}
  if #result.plugins > 0 then
    updated[#updated + 1] = count(#result.plugins, "plugin")
    lines[#lines + 1] = "Plugins: " .. table.concat(result.plugins, ", ")
  end
  if #result.tools > 0 then
    updated[#updated + 1] = count(#result.tools, "tool")
    lines[#lines + 1] = "Tools: " .. table.concat(result.tools, ", ")
  end
  if #updated > 0 then
    table.insert(lines, 1, "Updated " .. table.concat(updated, " and ") .. ". Restart Neovim to use them.")
    notify(table.concat(lines, "\n"))
  elseif verbose and #result.errors == 0 then
    notify("Everything is up to date.")
  end
  if #result.errors > 0 then
    notify("Failed to update " .. table.concat(result.errors, ", ") .. ".\n" .. log_hint(), vim.log.levels.WARN)
  end
end

--- Start the detached worker.
---@param verbose? boolean
local function start(verbose)
  update_state(function(state)
    state.started_at = os.time()
  end)

  local function failed(reason)
    update_state(function(state)
      state.started_at = nil
    end)
    notify("The update did not finish (" .. reason .. ").\n" .. log_hint(), vim.log.levels.ERROR)
  end

  local log = assert(vim.uv.fs_open(log_file, "w", 420)) -- 0644
  local handle, err = vim.uv.spawn(vim.v.progpath, {
    -- stylua: ignore
    args = {
      "--headless", "-n", "-i", "NONE",
      "-c", "lua require('config.autoupdate').worker()",
      "-c", "qall!", -- reached only if the worker errors out
    },
    stdio = { nil, log, log },
    cwd = vim.fn.stdpath("config"), -- away from any project-local .lazy.lua
    detached = true,
  }, function(code)
    vim.schedule(function()
      if read_state().started_at then
        return failed("exit code " .. code)
      end
      -- refresh the pending count in the statusline
      pcall(require("lazy.manage.checker").fast_check, { report = false })
      report(verbose)
    end)
  end)
  vim.uv.fs_close(log)
  if not handle then
    return failed(tostring(err))
  end
  handle:unref()
end

--- Runs after each background check by lazy.nvim's checker.
local function on_check()
  local state = read_state()
  if state.paused or is_running(state) or os.time() - (state.last_update or 0) < INTERVAL then
    return
  end
  if require("lazy.view").visible() then
    return -- the user is reviewing updates in :Lazy
  end
  -- Every fetch failed: we're offline, so wait for a later check.
  local Plugin = require("lazy.core.plugin")
  local online = vim.iter(require("lazy").plugins()):any(function(plugin)
    return plugin._.installed and not Plugin.has_errors(plugin)
  end)
  if online then
    start()
  end
end

---@param result jt.AutoUpdateResult
local function update_tools(result)
  local registry = require("mason-registry")
  local refreshed ---@type boolean?
  registry.update(function(success)
    refreshed = success
  end)
  vim.wait(TIMEOUT * 1000, function()
    return refreshed ~= nil
  end)
  if not refreshed then
    result.errors[#result.errors + 1] = "the Mason registry"
    return
  end

  local pending = 0
  for _, name in ipairs(registry.get_installed_package_names()) do
    -- a package can be installed but gone from the registry
    local pkg = registry.has_package(name) and registry.get_package(name)
    local from = pkg and pkg:get_installed_version()
    local to = from and pkg:get_latest_version()
    if from and from ~= to and not pkg:is_installing() then
      pending = pending + 1
      pkg:install({ version = to }, function(success, err)
        pending = pending - 1
        if success then
          result.tools[#result.tools + 1] = name
        else
          result.errors[#result.errors + 1] = name
          print(("[mason] %s %s -> %s: %s\n"):format(name, from, to, tostring(err)))
        end
      end)
    end
  end
  vim.wait(TIMEOUT * 1000, function()
    return pending == 0
  end)
end

---@param result jt.AutoUpdateResult
local function update_plugins(result)
  local Config = require("lazy.core.config")
  local Plugin = require("lazy.core.plugin")
  local lock = read_file(Config.options.lockfile)

  require("lazy.manage").update({ wait = true, show = false })

  for name, plugin in pairs(Config.plugins) do
    local updated = plugin._.updated
    if Plugin.has_errors(plugin) then
      result.errors[#result.errors + 1] = name
    elseif updated and updated.from ~= updated.to then
      result.plugins[#result.plugins + 1] = name
    end
  end

  if lock and lock ~= read_file(Config.options.lockfile) then
    write_file(("%s/%s.json"):format(snapshot_dir, os.date("%Y-%m-%d %H.%M.%S")), lock)
    local snapshots = M.snapshots()
    for i = KEEP_SNAPSHOTS + 1, #snapshots do
      vim.uv.fs_unlink(snapshot_dir .. "/" .. snapshots[i] .. ".json")
    end
  end
end

---@param result jt.AutoUpdateResult
local function update_parsers(result)
  -- nvim-treesitter's build step returns before its parsers are compiled; wait for them
  local ok, installed = require("nvim-treesitter").update():pwait(TIMEOUT * 1000)
  if not (ok and installed) then
    result.errors[#result.errors + 1] = "treesitter parsers"
    print("[treesitter] " .. (ok and "some parsers failed to install" or tostring(installed)) .. "\n")
  end
end

--- Entry point of the headless Neovim. Never call it from an interactive session: it quits.
function M.worker()
  assert(vim.uv.new_timer()):start(TIMEOUT * 1000, 0, function()
    io.stderr:write("\nautoupdate: timed out\n")
    os.exit(1)
  end)

  require("lazy.core.config").options.headless.process = false -- no git progress in the log

  ---@type jt.AutoUpdateResult
  local result = { plugins = {}, tools = {}, errors = {} }
  -- Tools go first, so Mason isn't replaced on disk while it is installing them.
  for _, step in ipairs({
    { "Mason tools", update_tools },
    { "plugins", update_plugins },
    { "treesitter parsers", update_parsers },
  }) do
    local ok, err = xpcall(step[2], debug.traceback, result)
    if not ok then
      result.errors[#result.errors + 1] = step[1]
      print("[" .. step[1] .. "] " .. tostring(err) .. "\n")
    end
  end
  for _, names in pairs(result) do
    table.sort(names)
  end

  update_state(function(state)
    state.started_at = nil
    state.last_update = os.time()
    state.result = result
  end)
  vim.cmd("qall!")
end

--- Lockfiles saved before each update, newest first.
---@return string[]
function M.snapshots()
  local names = {}
  for file in vim.fs.dir(snapshot_dir) do
    names[#names + 1] = file:match("^(.*)%.json$")
  end
  table.sort(names, function(a, b)
    return a > b
  end)
  return names
end

function M.update()
  if is_running(read_state()) then
    return notify("An update is already running.")
  end
  update_state(function(state)
    state.paused = nil
  end)
  notify("Updating in the background…")
  start(true)
end

function M.rollback()
  if is_running(read_state()) then
    return notify("An update is running; try again when it finishes.", vim.log.levels.WARN)
  end
  local snapshots = M.snapshots()
  if #snapshots == 0 then
    return notify("There is no update to roll back.")
  end
  vim.ui.select(snapshots, {
    prompt = "Restore plugins to before the update of",
    format_item = function(name)
      return (name:gsub("%.", ":"))
    end,
  }, function(name)
    if not name then
      return
    end
    local lock = vim.json.decode(assert(read_file(snapshot_dir .. "/" .. name .. ".json")))
    -- Plugins added since then aren't in the snapshot, and a restore would update them.
    local plugins = vim.tbl_filter(function(plugin)
      return lock[plugin.name] ~= nil and plugin._.installed
    end, require("lazy").plugins())

    update_state(function(state)
      state.paused = true -- or the next check would undo the rollback
    end)
    local Lock = require("lazy.manage.lock")
    Lock.lock, Lock._loaded = lock, true
    require("lazy.manage").restore({ plugins = plugins })
    notify("Restart Neovim when the restore finishes. Auto-update is paused until you run :AutoUpdate.")
  end)
end

function M.setup()
  vim.api.nvim_create_user_command("AutoUpdate", M.update, { desc = "Update plugins, tools and parsers now" })
  vim.api.nvim_create_user_command("AutoUpdateRollback", M.rollback, { desc = "Undo an automatic plugin update" })
  vim.api.nvim_create_autocmd("User", {
    group = vim.api.nvim_create_augroup("jt_autoupdate", { clear = true }),
    pattern = "LazyCheck",
    callback = on_check,
  })
  report()
end

return M
