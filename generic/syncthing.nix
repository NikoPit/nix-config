{ config, ... }:

let
  allDevices = builtins.attrNames config.services.syncthing.settings.devices;
in
{
  services.syncthing = {
    enable = true;

    settings = {
      folders = {
        notes = {
          path = "~/notes";
          devices = allDevices;
        };

        kimishinuClone = {
          path = "~/kimishinu-clone";
          devices = allDevices;
        };
      };
    };
  };
}
