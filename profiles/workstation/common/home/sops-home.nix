{ config, pkgs, ... }:

let
  sopsKeyFile = "${config.xdg.configHome}/sops/age/keys.txt";
in
{
  sops.age.keyFile = sopsKeyFile;
  home.packages = [ pkgs.sops ];

  programs.fish.shellAliases.se = "SOPS_AGE_KEY_FILE=${sopsKeyFile} sops";
}
