{
  config,
  homeModule,
  inputs,
  lib,
  platform,
  ...
}:

let
  # Nix-on-Droid provides its own single-user Home Manager integration.
  android = platform == "nix-on-droid";
in
{
  imports = lib.optional (!android) inputs.homeManager."${platform}Modules".home-manager;

  home-manager = {
    extraSpecialArgs = { inherit inputs; };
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
