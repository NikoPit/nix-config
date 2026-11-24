{ pkgs, ... }:

{
  imports = [
    ./shell.nix
    ../shared/identity.nix
    ../shared/flake-directory.nix
    ../shared/stylix.nix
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
