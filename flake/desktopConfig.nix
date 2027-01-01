inputs:
{ hostName, homeModules }:
{ config, ... }:

let
  mkHome = import ./mkHome.nix inputs;
in
{
  networking.hostName = hostName;
  nixpkgs.overlays = [ (import ./nixpkgs-overlays.nix inputs) ];
  stylix.homeManagerIntegration.autoImport = false;

  home-manager = {
    extraSpecialArgs = { inherit (inputs) firefoxAddons; };
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "bak";
    overwriteBackup = true;

    users.${config.personal.user.name} = mkHome homeModules;
  };
}
