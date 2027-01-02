inputs:

hostName: profiles:

let
  systemConfig = import ./mkSystemConfig.nix inputs {
    inherit hostName profiles;
    platform = "darwin";
  };
in
inputs.nixDarwin.lib.darwinSystem {
  inherit (systemConfig) modules specialArgs;
}
