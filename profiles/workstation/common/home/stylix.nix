{ inputs, ... }:

{
  imports = [ inputs.stylix.homeModules.stylix ];
  stylix.overlays.enable = false;
}
