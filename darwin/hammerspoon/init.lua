hs.autoLaunch(false)
hs.automaticallyCheckForUpdates(false)
hs.dockicon.hide()

-- Keep feature watchers in a global table so Lua's GC does not collect them.
_G.NixHammerspoon = {
  quitOnLastWindow = dofile("@quitOnLastWindow@"),
  autoReload = dofile("@autoReload@"),
}
