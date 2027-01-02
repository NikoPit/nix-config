{ inputs, ... }:

{
  imports = [ inputs.sopsNix.homeManagerModules.sops ];
}
