{
  globalModifier = "ALT";

  # TODO: remove this after my home manager pr gets merged
  home.file.".hushlogin".text = "";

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
