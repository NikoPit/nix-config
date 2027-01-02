inputs:

{
  platform,
  hostName,
  imports,
}:

{ config, lib, ... }:

let
  # Nix-on-Droid provides its own single-user Home Manager integration.
  android = platform == "nix-on-droid";
  subdirectories = path: lib.filterAttrs (_: type: type == "directory") (builtins.readDir path);
  sharedHostModules = lib.concatMap (
    platform:
    let
      platformPath = ../hosts + "/${platform}";
    in
    builtins.filter builtins.pathExists (
      map (host: platformPath + "/${host}/home-shared.nix") (
        builtins.attrNames (subdirectories platformPath)
      )
    )
  ) (builtins.attrNames (subdirectories ../hosts));
  home = {
    home.stateVersion = "25.05";
    imports = sharedHostModules ++ imports;
  };
in
{
  imports = lib.optional (!android) inputs.homeManager."${platform}Modules".home-manager;

  home-manager = {
    useGlobalPkgs = true;
    extraSpecialArgs = {
      inherit inputs;
    }
    // lib.optionalAttrs android { deviceName = hostName; };
  }
  // (
    if android then
      {
        config = home;
      }
    else
      {
        useUserPackages = true;
        backupFileExtension = "bak";
        overwriteBackup = true;
        users.${config.personal.user.name} = home;
      }
  );
}
