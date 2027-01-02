inputs:

deviceName: profiles:

let
  inherit (inputs.nixpkgs) lib;
  platform = "nix-on-droid";
  profileModules = import ../profiles lib { inherit platform profiles; };
  mkHome = import ./mkHome.nix inputs;

  system = "aarch64-linux";
  pkgs = import inputs.nixpkgs {
    inherit system;
    overlays = [
      inputs.nixOnDroid.overlays.default
      (import ./nixpkgs-overlays.nix inputs)
    ];
  };
in
inputs.nixOnDroid.lib.nixOnDroidConfiguration {
  inherit pkgs;
  extraSpecialArgs = {
    inherit deviceName inputs platform;
    homeModule = mkHome [
      profileModules.home
      ../hosts/nix-on-droid/${deviceName}/home.nix
    ];
  };
  home-manager-path = inputs.homeManager.outPath;

  modules = [
    profileModules.system
    ../hosts/nix-on-droid/${deviceName}/system.nix
    (
      { config, ... }:

      {
        system.stateVersion = "24.05";
        user.userName = config.personal.user.name;
      }
    )
  ];
}
