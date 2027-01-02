inputs:

hostName: profiles:

let
  systemConfig = import ./mkSystemConfig.nix inputs {
    inherit hostName profiles;
    platform = "nixos";
  };
in
inputs.nixpkgs.lib.nixosSystem {
  inherit (systemConfig) modules specialArgs;
}
