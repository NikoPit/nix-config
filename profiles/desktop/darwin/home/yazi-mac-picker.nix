{ inputs, ... }:

{
  imports = [ inputs.yaziMacPicker.homeManagerModules.default ];

  services.yazi-mac-picker = {
    enable = true;
    settings = {
      terminal = "ghostty";
    };
  };
}
