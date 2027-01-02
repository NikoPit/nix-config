{
  homeModule,
  inputs,
  hostName,
  platform,
}:

{ config, lib, ... }:

let
  # Nix-on-Droid provides its own single-user Home Manager integration.
  android = platform == "nix-on-droid";
in
{
  imports = lib.optional (!android) inputs.homeManager."${platform}Modules".home-manager;

  home-manager = {
    extraSpecialArgs = {
      inherit inputs;
    }
    // lib.optionalAttrs android { deviceName = hostName; };
    useGlobalPkgs = true;
  }
  // (
    if android then
      {
        config = homeModule;
      }
    else
      {
        useUserPackages = true;
        backupFileExtension = "bak";
        overwriteBackup = true;
        users.${config.personal.user.name} = homeModule;
      }
  );
}
