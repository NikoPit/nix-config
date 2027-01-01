inputs:
let
  mkDesktopModules = import ./mkDesktopModules.nix inputs;
in
hostName:
inputs.nixpkgs.lib.nixosSystem {
  modules =
    mkDesktopModules {
      inherit hostName;
      platform = "nixos";
      sharedModules = [ ../modules/shared/nixos ];
    }
    ++ [
      inputs.homeManager.nixosModules.home-manager
      inputs.stylix.nixosModules.stylix
      inputs.disko.nixosModules.disko
      inputs.sopsNix.nixosModules.sops
    ];
}
