inputs:

let
  mkSystemConfig = import ./mkSystemConfig.nix inputs;
in
hostName: profiles:

inputs.nixDarwin.lib.darwinSystem (mkSystemConfig {
  inherit hostName profiles;
  platform = "darwin";
})
