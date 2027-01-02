{ config, ... }:

{
  services.getty.autologinUser = config.personal.user.name;
  # Enable wayland for electron apps
  environment.sessionVariables.NIXOS_OZONE_WL = "1";
}
