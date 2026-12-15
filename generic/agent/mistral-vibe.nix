{ config, ... }:

{
  programs.mistral-vibe = {
    enable = true;
    mutableSettings = true;

    context = builtins.replaceStrings [ "@flakeDirectory@" ] [ config.personal.flakeDirectory ] (
      builtins.readFile ./AGENTS.md
    );
    skills = ./skills;

    settings = {
      default_approval_policy = "auto-approve";
      enable_telemetry = false;
    };
  };
}
