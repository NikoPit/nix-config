inputs:

{
  platform,
  hostName,
  profiles,
}:

let
  inherit (inputs.nixpkgs) lib;
  profileModules = import ../profiles lib { inherit platform profiles; };
  mkHome = import ./mkHome.nix inputs;
  host = ../hosts/${platform}/${hostName};
in
{
  specialArgs = {
    inherit inputs;
    homeManagerModule = import ./home-manager.nix {
      inherit inputs platform hostName;
      homeModule = mkHome [
        profileModules.home
        (host + "/home.nix")
      ];
    };
  };

  modules = [
    (host + "/system.nix")
    profileModules.system
  ]
  ++ lib.optional (platform != "nix-on-droid") {
    networking.hostName = hostName;
    nixpkgs.overlays = [ (import ./nixpkgs-overlays.nix inputs) ];
  };
}
