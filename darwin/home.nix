{
  globalModifier = "ALT";

  home.quietLogin = true;

  targets.darwin = {
    linkApps.enable = false;
    copyApps.enable = true;
  };

  imports = [
    ./autostarts.nix
    ./ns.nix
    ./firefox.nix
    ./ghostty.nix
    ./screenshot.nix
    ./yazi-mac-picker.nix
    ./apps.nix
  ];
}
