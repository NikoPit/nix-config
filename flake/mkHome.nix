inputs:
{
  username,
  homeDirectory,
  extraImports,
}:
let
  lib = inputs.nixpkgs.lib;
  subdirectories = path: lib.filterAttrs (_: type: type == "directory") (builtins.readDir path);
  sharedHostModules = lib.concatMap (
    platform:
    let
      platformPath = ../hosts + "/${platform}";
    in
    map (host: platformPath + "/${host}/home-shared.nix") (
      builtins.attrNames (subdirectories platformPath)
    )
  ) (builtins.attrNames (subdirectories ../hosts));
in
{
  home = {
    stateVersion = "25.05";
  }
  // lib.optionalAttrs (username != null) { inherit username; }
  // lib.optionalAttrs (homeDirectory != null) { inherit homeDirectory; };

  imports = [
    inputs.sopsNix.homeManagerModules.sops
    inputs.nixcraft.homeModules.default
    inputs.nixvim.homeModules.nixvim
    inputs.stylix.homeModules.stylix

    ../modules/shared/common
    ../modules/home/common
  ]
  ++ sharedHostModules
  ++ extraImports;
}
