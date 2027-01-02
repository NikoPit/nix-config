inputs:

{
  platform,
  hostName,
  profiles,
}:

let
  inherit (inputs.nixpkgs) lib;
  profileModules = import ../profiles lib { inherit platform profiles; };
  host = ../hosts/${platform}/${hostName};
in
{
  specialArgs = { inherit inputs; };

  modules = [
    (host + "/system.nix")
    profileModules.system
    (import ./mkHomeModule.nix inputs {
      inherit platform hostName;
      extraImports = [
        profileModules.home
      ]
      ++ lib.optional (builtins.pathExists (host + "/home.nix")) (host + "/home.nix");
    })
  ]
  ++ lib.optional (platform != "nix-on-droid") {
    networking.hostName = hostName;
    nixpkgs.overlays = [ (import ./nixpkgs-overlays.nix inputs) ];
  };
}
