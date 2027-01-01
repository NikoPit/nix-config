inputs:
{
  platform,
  hostName,
  sharedModules ? [ ],
  extraHomeModules ? [ ],
}:
let
  mkHome = import ./mkHome.nix inputs;
  host = ../hosts/${platform}/${hostName};
in
[
  (host + "/system.nix")
  ../modules/system/${platform}
  ../modules/system/desktop
  ../modules/shared/common
]
++ sharedModules
++ [
  ({ config, ... }: {

    networking.hostName = hostName;
    nixpkgs.overlays = [ (import ./nixpkgs-overlays.nix inputs) ];
    stylix.homeManagerIntegration.autoImport = false;

    home-manager = {
      extraSpecialArgs = { inherit (inputs) firefoxAddons; };
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "bak";
      overwriteBackup = true;

      users.${config.personal.user.name} = mkHome (
        sharedModules
        ++ [
          ../modules/home/${platform}
          ../modules/home/desktop
          (host + "/home.nix")
          inputs.rxwpe.homeManagerModules.default
        ]
        ++ extraHomeModules
      );
    };
  })
]
