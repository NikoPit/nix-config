{
  config,
  getAppInfo,
  ...
}:

let
  ghostty = (getAppInfo config.programs.ghostty.package).launchCommand;
in
{
  keybinds = [
    {
      combo = {
        mods = [ config.globalModifier ];
        key = "Q";
      };
      action.exec = ghostty;
    }
  ];

  programs.ghostty = {
    enable = true;
    enableFishIntegration = true;

    settings = {
      cursor-color = config.lib.stylix.colors.base0D;
      cursor-opacity = 0.5;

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
