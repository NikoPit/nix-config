inputs:

hostName: profiles:

let
  systemConfig = import ./mkSystemConfig.nix inputs {
    inherit hostName profiles;
    platform = "darwin";
  };
in
inputs.nixDarwin.lib.darwinSystem {
  inherit (systemConfig) specialArgs;

  modules = systemConfig.modules ++ [
    inputs.homeManager.darwinModules.home-manager

    (import ./mkNixosDarwinModule.nix inputs {
      inherit hostName;
      inherit (systemConfig) homeModule;
    })
  ];
}
