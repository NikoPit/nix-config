{ lib, ... }:

{
  personal.flakeDirectory = lib.mkForce "/mnt/nix-config";
  services.syncthing.enable = lib.mkForce false;
}
