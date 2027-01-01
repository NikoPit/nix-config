{
  globalModifier = "SUPER";

  imports = [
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
