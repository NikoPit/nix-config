inputs:
let
  mkHome = import ./mkHome.nix inputs;
in
hostname:
inputs.nixDarwin.lib.darwinSystem {
  specialArgs = { inherit hostname; };

  modules = [
    ../hosts/darwin/${hostname}/system.nix

    ../modules/system/darwin
    ../modules/system/desktop

    ../modules/shared/common

    inputs.homeManager.darwinModules.home-manager
    ({ config, ... }: {
      nixpkgs.overlays = [ (import ./nixpkgs-overlays.nix inputs) ];

      home-manager = {
        extraSpecialArgs = {
          inherit hostname;

          firefoxAddons = inputs.firefoxAddons;
        };

        useGlobalPkgs = true;
        useUserPackages = true;

        sharedModules = [
          { stylix.overlays.enable = false; }
        ];

        backupFileExtension = "bak";
        overwriteBackup = true;

        users.${config.personal.user.name} = mkHome {
          username = config.personal.user.name;
          homeDirectory = "/Users/${config.personal.user.name}";

          extraImports = [
            ../modules/home/darwin
            ../modules/home/desktop
            ../hosts/darwin/${hostname}/home.nix
            inputs.rxwpe.homeManagerModules.default
            inputs.yaziMacPicker.homeManagerModules.default
          ];
        };
      };
    })

    inputs.stylix.darwinModules.stylix
    {
      stylix.homeManagerIntegration.autoImport = false;
    }
    inputs.sopsNix.darwinModules.sops

    {
      networking.hostName = hostname;
    }
  ];
}
