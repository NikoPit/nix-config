{
  config,
  lib,
  settings,
  ...
}:

let
  ghostty = lib.getExe config.programs.ghostty.package;
in
{
  keybinds = [
    {
      combo = {
        mods = [ "SUPER" ];
        key = "Q";
      };
      action.exec = ghostty;
    }
  ];

  programs.ghostty = {
    enable = true;
    enableFishIntegration = true;

    settings = {
      cursor-color = settings.palette.blue1;
      cursor-opacity = 0.5;

      window-decoration = "none";
      window-padding-x = 10;
      window-padding-y = 5;

      quick-terminal-position = "center";
      quick-terminal-size = "40%,40%";
      quick-terminal-autohide = true;

      keybind = [
        "global:ctrl+backquote=toggle_quick_terminal"
      ];
    };
  };
}
