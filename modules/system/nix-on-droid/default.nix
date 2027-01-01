{ pkgs, ... }:

{
  imports = [
    ./shell.nix
    ../../common/identity.nix
    ../../common/flake-directory.nix
    ../../common/stylix.nix
  ];

  nix.package = pkgs.lixPackageSets.stable.lix;

  environment.motd = "";

  android-integration = {
    termux-open.enable = true;
    termux-open-url.enable = true;
    xdg-open.enable = true;
    termux-wake-lock.enable = true;
    termux-wake-unlock.enable = true;
  };
}
