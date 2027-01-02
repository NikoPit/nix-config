inputs:

{
  platform,
  hostName,
  profiles,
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
  {
    networking.hostName = hostName;
    nixpkgs.overlays = [ (import ./nixpkgs-overlays.nix inputs) ];
  }
]
++ lib.optionals (builtins.elem "workstation" profiles) [
  inputs.homeManager."${platform}Modules".home-manager
  (
    { config, ... }:

    {
      home-manager = {
        extraSpecialArgs = { inherit inputs; };
        useGlobalPkgs = true;
        useUserPackages = true;
        backupFileExtension = "bak";
        overwriteBackup = true;

        users.${config.personal.user.name} = mkHome [
          (profileModule "home")
          (host + "/home.nix")
        ];
      };
    }
  )
]
