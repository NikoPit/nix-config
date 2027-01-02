inputs:

deviceName: profiles:

let
  inherit (inputs.nixpkgs) lib;
  profileModule = import ../profiles/mkProfileModule.nix lib {
    platform = "nix-on-droid";
    inherit profiles;
  };
  mkHome = import ./mkHome.nix inputs;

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
  extraSpecialArgs = { inherit deviceName; };
  home-manager-path = inputs.homeManager.outPath;

  modules = [
    (profileModule "system")
    ../hosts/nix-on-droid/${deviceName}/system.nix
    (
      { config, ... }:

      {
        system.stateVersion = "24.05";
        user.userName = config.personal.user.name;
      }
    )
  ]
  ++ lib.optionals (builtins.elem "workstation" profiles) [
    inputs.stylix.nixOnDroidModules.stylix
    {
      stylix.overlays.enable = false;
      stylix.homeManagerIntegration.autoImport = false;
    }

    {
      home-manager = {
        useGlobalPkgs = true;

        extraSpecialArgs = { inherit deviceName; };

        config = mkHome [
          (profileModule "home")
          ../hosts/nix-on-droid/${deviceName}/home.nix
        ];
      };
    }
  ];
}
