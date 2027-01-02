{ inputs, ... }:

{
  imports = [ inputs.sopsNix.nixosModules.sops ];
}
