{ inputs, ... }:

{
  imports = [ inputs.stylix.darwinModules.stylix ];
  stylix.homeManagerIntegration.autoImport = false;
}
