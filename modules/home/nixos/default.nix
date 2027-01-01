{
  globalModifier = "SUPER";

  imports = [
    ../../common/nixos/stylix.nix
    ./hyprland

    ./app-launcher.nix
    ./hyprshot.nix
    ./volset.nix
    ./fcitx.nix

    ./apps.nix
    ./ns.nix

    ./music
    ./minecraft
  ];
}
