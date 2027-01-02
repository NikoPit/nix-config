inputs:

let
  mkSystemArgs = import ./mkSystemArgs.nix inputs;
in
hostName: profiles:

inputs.nixpkgs.lib.nixosSystem (mkSystemArgs {
  inherit hostName profiles;
  platform = "nixos";
})
