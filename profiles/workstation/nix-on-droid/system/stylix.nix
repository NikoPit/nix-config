{ inputs, ... }:

{
  imports = [ inputs.stylix.nixOnDroidModules.stylix ];
  stylix = {
    overlays.enable = false;
    homeManagerIntegration.autoImport = false;
  };
}
