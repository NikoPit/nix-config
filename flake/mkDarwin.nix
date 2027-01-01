inputs:
let
  mkDesktopModules = import ./mkDesktopModules.nix inputs;
in
hostName:
inputs.nixDarwin.lib.darwinSystem {
  modules =
    mkDesktopModules {
      inherit hostName;
      platform = "darwin";
      extraHomeModules = [ inputs.yaziMacPicker.homeManagerModules.default ];
    }
    ++ [
      inputs.homeManager.darwinModules.home-manager
      inputs.stylix.darwinModules.stylix
      inputs.sopsNix.darwinModules.sops
    ];
}
