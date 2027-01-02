inputs:

{
  platform,
  hostName,
  profiles,
}:

let
  inherit (inputs.nixpkgs) lib;
  profileModules = import ../profiles lib { inherit platform profiles; };
  host = ../hosts/${platform}/${hostName};
  hostHome = host + "/home.nix";
  homeModule = import ./mkHomeModule.nix (
    [ profileModules.home ] ++ lib.optional (builtins.pathExists hostHome) hostHome
  );
in
{
  inherit homeModule;
  specialArgs = { inherit inputs; };

  modules = [
    (host + "/system.nix")
    profileModules.system
  ]
  ++ lib.optionals (platform != "nix-on-droid") [
    inputs.homeManager."${platform}Modules".home-manager
    (
      { config, ... }:

      {
        networking.hostName = hostName;
        nixpkgs.overlays = [ (import ./nixpkgs-overlays.nix inputs) ];

        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;
          backupFileExtension = "bak";
          overwriteBackup = true;
          extraSpecialArgs = { inherit inputs; };
          users.${config.personal.user.name} = homeModule;
        };
      }
    )
  ];
}
