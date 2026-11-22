{
  # TODO: remove this after my home manager pr gets merged
  home.file.".hushlogin".text = "";

  targets.darwin = {
    linkApps.enable = false;
    copyApps.enable = true;
  };

  imports = [
    ./ns.nix
    ./ghostty.nix
    ./keybinds.nix
    ./screenshot.nix
  ];
}
