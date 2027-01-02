inputs:

{
  platform,
  hostName,
  profiles,
  extraHomeModules ? [ ],
}:

let
  inherit (inputs.nixpkgs) lib;
  profileModule = import ../profiles/mkProfileModule.nix lib { inherit platform profiles; };
  mkHome = import ./mkHome.nix inputs;
  host = ../hosts/${platform}/${hostName};
in
[
  (host + "/system.nix")
  (profileModule "system")
  inputs.sopsNix."${platform}Modules".sops
  {
    networking.hostName = hostName;
    nixpkgs.overlays = [ (import ./nixpkgs-overlays.nix inputs) ];
  }
]
++ lib.optionals (builtins.elem "workstation" profiles) [
  inputs.homeManager."${platform}Modules".home-manager
  inputs.stylix."${platform}Modules".stylix
  (
    { config, ... }:

    {
      stylix.homeManagerIntegration.autoImport = false;

      home-manager = {
        extraSpecialArgs = { inherit (inputs) firefoxAddons; };
        useGlobalPkgs = true;
        useUserPackages = true;
        backupFileExtension = "bak";
        overwriteBackup = true;

        users.${config.personal.user.name} = mkHome (
          [
            (profileModule "home")
            (host + "/home.nix")
          ]
          ++ lib.optionals (builtins.elem "desktop" profiles) [
            inputs.rxwpe.homeManagerModules.default
          ]
          ++ extraHomeModules
        );
      };
    }
  )
]
