inputs: deviceName:
let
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
    inputs.stylix.nixOnDroidModules.stylix
    {
      stylix.overlays.enable = false;
      stylix.homeManagerIntegration.autoImport = false;
    }

    ../modules/shared/common
    ../modules/system/nix-on-droid
    ../hosts/nix-on-droid/${deviceName}/system.nix

    ({ config, ... }: {
      system.stateVersion = "24.05";
      user.userName = config.personal.user.name;

      home-manager = {
        useGlobalPkgs = true;

        sharedModules = [
          { stylix.overlays.enable = false; }
        ];

        extraSpecialArgs = { inherit deviceName; };

        config = mkHome {
          # Let nix-on-droid set the username and homeDirectory
          username = null;
          homeDirectory = null;

          extraImports = [
            ../modules/home/nix-on-droid
            ../hosts/nix-on-droid/${deviceName}/home.nix
          ];
        };
      };
    })
  ];
}
