inputs:

hostName: profiles:

let
  systemConfig = import ./mkSystemConfig.nix inputs {
    inherit hostName profiles;
    platform = "nixos";
  };
in
inputs.nixpkgs.lib.nixosSystem {
  inherit (systemConfig) specialArgs;

  modules = systemConfig.modules ++ [
    inputs.homeManager.nixosModules.home-manager

    (import ./mkHostModule.nix inputs {
      inherit hostName;
      inherit (systemConfig) homeModule;
    })
  ];
}
