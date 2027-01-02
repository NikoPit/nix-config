inputs:

{ hostName, homeModule }:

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
