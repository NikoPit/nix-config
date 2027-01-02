inputs:

deviceName: profiles:

let
  systemConfig = import ./mkSystemConfig.nix inputs {
    platform = "nix-on-droid";
    hostName = deviceName;
    inherit profiles;
  };

  system = "aarch64-linux";
  pkgs = import inputs.nixpkgs {
    inherit system;
    overlays = [
      inputs.nixOnDroid.overlays.default
      (import ./nixpkgs-overlays.nix inputs)
    ];
  };
in
inputs.nixOnDroid.lib.nixOnDroidConfiguration {
  inherit pkgs;
  modules = systemConfig.modules ++ [
    {
      home-manager = {
        useGlobalPkgs = true;
        extraSpecialArgs = { inherit inputs deviceName; };
        config = systemConfig.homeModule;
      };
    }
  ];
  extraSpecialArgs = systemConfig.specialArgs;
  home-manager-path = inputs.homeManager.outPath;
}
