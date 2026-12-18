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
    ./power-alias.nix
    ./firefox.nix
    ./ghostty.nix
    ./screenshot.nix
    ./yazi-mac-picker.nix
    ./apps.nix
  ];
}
