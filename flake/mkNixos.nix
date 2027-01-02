inputs:

let
  mkSystemModules = import ./mkSystemModules.nix inputs;
in
hostName: profiles:

inputs.nixpkgs.lib.nixosSystem {
  modules =
    mkSystemModules {
      inherit hostName profiles;
      platform = "nixos";
      extraHomeModules = inputs.nixpkgs.lib.optional (builtins.elem "gaming" profiles) inputs.nixcraft.homeModules.default;
    }
    ++ [ inputs.disko.nixosModules.disko ];
}
