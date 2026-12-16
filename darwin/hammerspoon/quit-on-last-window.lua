-- Automatically quit regular macOS GUI apps when their last window closes
-- (Windows/Linux-style close behavior).

local yabaiPath = "@yabai@"

-- Apps that should stay running even when all their windows are closed.
local excludedApps = {
  ["Finder"] = true,
  ["Hammerspoon"] = true,
}

-- An app is only quit after staying windowless for the grace period plus several
-- confirmations. Entering or leaving fullscreen can leave an app without a
-- trackable window for a moment, and a single sample would kill it mid-transition.
local graceSeconds = 2
local confirmationSeconds = 0.75
local confirmationsRequired = 3

-- Allows every window, in every Space and of every role, so a window that is
-- borderless or still being replaced by the app still counts as a window.
local windowFilter = hs.window.filter.new(true)

local pendingChecks = {}

local function shouldQuitApp(app)
  if not app or not app:isRunning() then
    return false
  end

  -- Only affect regular GUI apps (Dock/Cmd+Tab apps), not menu-bar or background agents.
  if app:kind() ~= 1 then
    return false
  end

  local name = app:name()
  if not name or excludedApps[name] then
    return false
  end

  return true
end

local function cancelPendingCheck(pid)
  local pending = pendingChecks[pid]
  if pending then
    pending:stop()
    pendingChecks[pid] = nil
  end
end

-- Any window of the app counts, whatever its role: fullscreen windows are often
-- borderless, so checking only for standard windows misses them.
local function filterWindowCount(pid)
  local count = 0
  for _, window in ipairs(windowFilter:getWindows()) do
    local windowApp = window:application()
    if windowApp and windowApp:pid() == pid then
      count = count + 1
    end
  end

  return count
end

-- `hs.application:allWindows()` only reports windows in the current Space, so it
-- is a supplement to the window filter, never the deciding signal.
local function applicationWindowCount(app)
  local ok, windows = pcall(app.allWindows, app)
  if not ok or type(windows) ~= "table" then
    return 0
  end

  return #windows
end

local function yabaiWindowCount(pid, callback)
  local answered = false
  local function answer(count)
    if answered then
      return
    end

    answered = true
    callback(count)
  end

  local task = hs.task.new(yabaiPath, function(exitCode, stdout)
    if exitCode ~= 0 or not stdout or stdout == "" then
      answer(nil)
      return
    end

    local ok, windows = pcall(hs.json.decode, stdout)
    if not ok or type(windows) ~= "table" then
      answer(nil)
      return
    end

    local count = 0
    for _, window in ipairs(windows) do
      if window.pid == pid then
        count = count + 1
      end
    end

    answer(count)
  end, { "-m", "query", "--windows" })

  if not task or not task:start() then
    answer(nil)
  end
end

local verifyWindowless

local function scheduleCheck(pid, attempt)
  cancelPendingCheck(pid)
  pendingChecks[pid] = hs.timer.doAfter(attempt == 1 and graceSeconds or confirmationSeconds, function()
    pendingChecks[pid] = nil
    verifyWindowless(pid, attempt)
  end)
end

verifyWindowless = function(pid, attempt)
  local app = hs.application.applicationForPID(pid)
  if not shouldQuitApp(app) then
    return
  end

  if filterWindowCount(pid) > 0 or applicationWindowCount(app) > 0 then
    return
  end

  yabaiWindowCount(pid, function(yabaiCount)
    local currentApp = hs.application.applicationForPID(pid)
    if not shouldQuitApp(currentApp) then
      return
    end

    -- Recheck after the yabai round trip: the app may have re-created its window
    -- while the query was running.
    if yabaiCount and yabaiCount > 0 then
      return
    end

    if filterWindowCount(pid) > 0 or applicationWindowCount(currentApp) > 0 then
      return
    end

    if attempt < confirmationsRequired then
      scheduleCheck(pid, attempt + 1)
      return
    end

    currentApp:kill()
  end)
end

windowFilter:subscribe(hs.window.filter.windowDestroyed, function(window, appName)
  local app = window and window:application()
  if not app and appName then
    app = hs.application.get(appName)
  end

  if not shouldQuitApp(app) then
    return
  end

  scheduleCheck(app:pid(), 1)
end)

-- A window showing up while a check is pending means the app replaced its window
-- instead of closing it for good, which is what toggling fullscreen looks like.
windowFilter:subscribe(hs.window.filter.windowCreated, function(window, appName)
  local app = window and window:application()
  if not app and appName then
    app = hs.application.get(appName)
  end

  if not app then
    return
  end

  cancelPendingCheck(app:pid())
end)

return {
  windowFilter = windowFilter,
}
