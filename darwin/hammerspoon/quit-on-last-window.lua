-- Automatically quit regular macOS GUI apps when their last window closes
-- (Windows/Linux-style close behavior).

local yabaiPath = "@yabai@"

-- Apps that should stay running even when all their windows are closed.
local excludedApps = {
  ["Finder"] = true,
  ["Hammerspoon"] = true,
}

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

local function hasRemainingYabaiWindows(pid, stdout)
  local ok, windows = pcall(hs.json.decode, stdout)
  if not ok or type(windows) ~= "table" then
    return nil
  end

  for _, win in ipairs(windows) do
    if win.pid == pid and (
      win["is-native-fullscreen"] or win.subrole == "AXStandardWindow" or win.subrole == "AXDialog"
    ) then
      return true
    end
  end

  return false
end

local function checkAndQuit(pid)
  pendingChecks[pid] = nil

  local app = hs.application.applicationForPID(pid)
  if not shouldQuitApp(app) then
    return
  end

  local task = hs.task.new(yabaiPath, function(exitCode, stdout)
    local currentApp = hs.application.applicationForPID(pid)
    if not shouldQuitApp(currentApp) then
      return
    end

    local hasWindows = nil
    if exitCode == 0 and stdout and stdout ~= "" then
      hasWindows = hasRemainingYabaiWindows(pid, stdout)
    end

    if hasWindows then
      return
    end

    -- Firefox can replace its window when entering fullscreen. Recheck before quitting
    -- in case yabai missed the replacement during the Space transition.
    for _, win in ipairs(currentApp:allWindows()) do
      if hasWindows == nil or win:isFullScreen() or win:isStandard() or win:subrole() == "AXDialog" then
        return
      end
    end

    currentApp:kill()
  end, { "-m", "query", "--windows" })

  if task then
    task:start()
  elseif #app:allWindows() == 0 then
    app:kill()
  end
end

local windowFilter = hs.window.filter.new(true)
windowFilter:subscribe(hs.window.filter.windowDestroyed, function(window, appName)
  local app = window and window:application()
  if not app and appName then
    app = hs.application.get(appName)
  end

  if not shouldQuitApp(app) then
    return
  end

  local pid = app:pid()
  if pendingChecks[pid] then
    pendingChecks[pid]:stop()
  end

  pendingChecks[pid] = hs.timer.doAfter(3, function()
    checkAndQuit(pid)
  end)
end)

return {
  windowFilter = windowFilter,
}
