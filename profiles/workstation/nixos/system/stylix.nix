{ inputs, ... }:

{
  imports = [ inputs.stylix.nixosModules.stylix ];
  stylix.homeManagerIntegration.autoImport = false;
}
