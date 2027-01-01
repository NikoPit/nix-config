inputs:
let
  mkHome = import ./mkHome.nix inputs;
in
hostname:
inputs.nixpkgs.lib.nixosSystem {
  specialArgs = { inherit hostname; };

  modules = [
    ../hosts/linux/${hostname}/system.nix

    ../modules/system/nixos
    ../modules/system/desktop

    ../modules/shared/common
    ../modules/shared/nixos

    inputs.homeManager.nixosModules.home-manager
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
          homeDirectory = "/home/${config.personal.user.name}";

          extraImports = [
            ../modules/shared/nixos
            ../modules/home/nixos
            ../modules/home/desktop
            ../hosts/linux/${hostname}/home.nix

            inputs.rxwpe.homeManagerModules.default
          ];
        };
      };
    })

    inputs.stylix.nixosModules.stylix
    {
      stylix.homeManagerIntegration.autoImport = false;
    }
    inputs.disko.nixosModules.disko
    inputs.sopsNix.nixosModules.sops

    {
      networking.hostName = hostname;
    }
  ];
}
