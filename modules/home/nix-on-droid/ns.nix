{
  config,
  deviceName,
  lib,
  ...
}:

{
  programs.fish.shellAliases.ns =
    "nix-on-droid switch --flake "
    + lib.escapeShellArg "${config.personal.flakeDirectory}#${deviceName}";
}
