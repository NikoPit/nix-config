{ config, pkgs, ... }:

{
  programs.opencode = {
    enable = true;
    mutableSettings = true;

    context = builtins.replaceStrings [ "@flakeDirectory@" ] [ config.personal.flakeDirectory ] (
      builtins.readFile ./AGENTS.md
    );
    skills = ./skills;

    extraPackages = with pkgs; [
      python3
      nodejs
      jq
    ];

    settings = {
      update = "disable";
      share = "disabled";

      permissions = [
        {
          action = "*";
          resource = "*";
          effect = "allow";
        }
      ];
    };
  };
}
