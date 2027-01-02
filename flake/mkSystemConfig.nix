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
  ];

  homeModule = import ./mkHomeModule.nix [
    profileModules.home
    (host + "/home.nix")
  ];
}
