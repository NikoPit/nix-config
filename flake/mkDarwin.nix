inputs:

let
  mkSystemArgs = import ./mkSystemArgs.nix inputs;
in
hostName: profiles:

inputs.nixDarwin.lib.darwinSystem (mkSystemArgs {
  inherit hostName profiles;
  platform = "darwin";
})
