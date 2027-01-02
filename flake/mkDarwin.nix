inputs:

let
  mkSystemModules = import ./mkSystemModules.nix inputs;
in
hostName: profiles:

inputs.nixDarwin.lib.darwinSystem {
  specialArgs = { inherit inputs; };
  modules = mkSystemModules {
    inherit hostName profiles;
    platform = "darwin";
  };
}
