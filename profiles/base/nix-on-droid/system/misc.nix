{ config, pkgs, ... }:

{
  system.stateVersion = "24.05";
  user.userName = config.personal.user.name;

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
