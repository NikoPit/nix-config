-- Auto-reload Hammerspoon when nix-darwin updates /etc/hammerspoon/init.lua.

local configWatcher = hs.pathwatcher.new("/etc/hammerspoon/", function(files)
  for _, file in ipairs(files) do
    if file:sub(-4) == ".lua" then
      hs.reload()
      return
    end
  end
end)
configWatcher:start()

return {
  configWatcher = configWatcher,
}
