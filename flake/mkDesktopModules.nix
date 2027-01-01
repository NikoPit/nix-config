inputs:
{
  platform,
  hostName,
  sharedModules ? [ ],
  extraHomeModules ? [ ],
}:
let
  desktopConfig = import ./desktopConfig.nix inputs;
  host = ../hosts/${platform}/${hostName};
  homeModules =
    sharedModules
    ++ [
      ../modules/home/${platform}
      ../modules/home/desktop
      (host + "/home.nix")
      inputs.rxwpe.homeManagerModules.default
    ]
    ++ extraHomeModules;
in
[
  (host + "/system.nix")
  ../modules/system/${platform}
  ../modules/system/desktop
  ../modules/shared/common
]
++ sharedModules
++ [
  (desktopConfig { inherit hostName homeModules; })
]
