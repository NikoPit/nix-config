inputs: extraImports:

let
  lib = inputs.nixpkgs.lib;
  subdirectories = path: lib.filterAttrs (_: type: type == "directory") (builtins.readDir path);
  sharedHostModules = lib.concatMap (
    platform:
    let
      platformPath = ../hosts + "/${platform}";
    in
    builtins.filter builtins.pathExists (
      map (host: platformPath + "/${host}/home-shared.nix") (
        builtins.attrNames (subdirectories platformPath)
      )
    )
  ) (builtins.attrNames (subdirectories ../hosts));
in
{
  home.stateVersion = "25.05";
  stylix.overlays.enable = false;

  imports = [
    inputs.sopsNix.homeManagerModules.sops
    inputs.nixvim.homeModules.nixvim
    inputs.stylix.homeModules.stylix
  ]
  ++ sharedHostModules
  ++ extraImports;
}
