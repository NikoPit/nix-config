inputs:

let
  mkSystemConfig = import ./mkSystemConfig.nix inputs;
in
hostName: profiles:

inputs.nixpkgs.lib.nixosSystem (mkSystemConfig {
  inherit hostName profiles;
  platform = "nixos";
})
