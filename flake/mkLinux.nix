inputs:
let
  settings = import ../settings;

  mkHome = import ./mkHome.nix inputs;
in
hostname:
inputs.nixpkgs.lib.nixosSystem {
  specialArgs = { inherit hostname settings; };

  modules = [
    ../hosts/linux/${hostname}/system.nix

    ../linux/system.nix
    ../desktop/system.nix

    ../shared

    inputs.homeManager.nixosModules.home-manager
    {
      nixpkgs.overlays = [ (import ./concord-overlay.nix inputs) ];

      home-manager = {
        extraSpecialArgs = {
          inherit
            hostname
            settings
            ;

          firefoxAddons = inputs.firefoxAddons;
        };

        useGlobalPkgs = true;
        useUserPackages = true;

        sharedModules = [
          { stylix.overlays.enable = false; }
        ];

        backupFileExtension = "bak";
        overwriteBackup = true;

        users.${settings.user.name} = mkHome {
          username = settings.user.name;
          homeDirectory = "/home/${settings.user.name}";

          extraImports = [
            ../linux/home.nix
            ../desktop/home.nix
            ../hosts/linux/${hostname}/home.nix

            inputs.rxwpe.homeManagerModules.default
          ];
        };
      };
    }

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
