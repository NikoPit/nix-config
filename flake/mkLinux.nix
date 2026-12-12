inputs:
let
  mkHome = import ./mkHome.nix inputs;
in
hostname:
let
  inherit (inputs.nixpkgs) lib;
  isLima = hostname == "lima";
in
inputs.nixpkgs.lib.nixosSystem {
  specialArgs = { inherit hostname; };

  modules = [
    ../hosts/linux/${hostname}/system.nix

    ../shared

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
          homeDirectory = config.users.users.${config.personal.user.name}.home;

          extraImports = [
            ../hosts/linux/${hostname}/home.nix
          ]
          ++ lib.optionals (!isLima) [
            ../linux/home.nix
            ../desktop/home.nix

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
  ]
  ++ (
    if isLima then
      [ (inputs.nixosLima + "/lima-init.nix") ]
    else
      [
        ../linux/system.nix
        ../desktop/system.nix
      ]
  );
}
