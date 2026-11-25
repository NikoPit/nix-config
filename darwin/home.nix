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
    ./ghostty.nix
    ./screenshot.nix
    ./apps.nix
  ];
}
