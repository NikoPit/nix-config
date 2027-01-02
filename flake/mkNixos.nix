inputs:

let
  mkSystemModules = import ./mkSystemModules.nix inputs;
in
hostName: profiles:

inputs.nixpkgs.lib.nixosSystem {
  specialArgs = { inherit inputs; };
  modules = mkSystemModules {
    inherit hostName profiles;
    platform = "nixos";
  };
}
