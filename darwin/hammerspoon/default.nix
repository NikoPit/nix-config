{
  config,
  lib,
  pkgs,
  ...
}:

let
  quitOnLastWindow = pkgs.replaceVars ./quit-on-last-window.lua {
    yabai = lib.getExe config.services.yabai.package;
  };

  configFile = pkgs.replaceVars ./init.lua {
    inherit quitOnLastWindow;
    autoReload = ./auto-reload.lua;
  };
in
{
  services.hammerspoon = {
    enable = true;
    inherit configFile;
  };
}
