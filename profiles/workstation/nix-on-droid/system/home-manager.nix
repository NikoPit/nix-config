{ deviceName, ... }:

{
  home-manager.extraSpecialArgs = { inherit deviceName; };
}
