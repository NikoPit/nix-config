{ config, ... }:
{
  system.stateVersion = "25.05";
  services.getty.autologinUser = config.personal.user.name;
  security.sudo.wheelNeedsPassword = false;
  programs.command-not-found.enable = false;
  # Enable wayland for electron apps
  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  documentation = {
    man.enable = false;
    nixos.enable = false;
  };
}
