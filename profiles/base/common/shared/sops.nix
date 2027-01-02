{ lib, options, ... }:

{
  # The Nix-on-Droid system does not load sops-nix.
  config = lib.optionalAttrs (options ? sops.defaultSopsFile) {
    sops.defaultSopsFile = ../../../../secrets.yaml;
  };
}
