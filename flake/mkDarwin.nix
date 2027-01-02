inputs:

let
  mkSystemModules = import ./mkSystemModules.nix inputs;
in
hostName: profiles:

inputs.nixDarwin.lib.darwinSystem {
  modules = mkSystemModules {
    inherit hostName profiles;
    platform = "darwin";
    extraHomeModules = [ inputs.yaziMacPicker.homeManagerModules.default ];
  };
}
