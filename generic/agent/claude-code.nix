{
  config,
  lib,
  pkgs,
  ...
}:

{
  sops.secrets.e-flowcode-claude-apikey = { };

  programs.claude-code = {
    enable = true;
    mutableSettings = true;

    context = builtins.replaceStrings [ "@flakeDirectory@" ] [ config.personal.flakeDirectory ] (
      builtins.readFile ./AGENTS.md
    );
    skills = ./skills;

    settings = {
      permissions.defaultMode = "bypassPermissions";
      sandbox.enabled = false;
      effortLevel = "xhigh";
      spinnerTipsEnabled = false;

      env = {
        ANTHROPIC_BASE_URL = "https://e-flowcode.cc";
        DISABLE_AUTOUPDATER = "1";
      };

      apiKeyHelper = "${lib.getExe' pkgs.coreutils "cat"} ${lib.escapeShellArg config.sops.secrets.e-flowcode-claude-apikey.path}";
    };

    mcpServers.playwright = {
      command = lib.getExe pkgs.playwright-mcp;
      args = [
        "--headless"
        "--isolated"
      ];
    };
  };

  home.packages = with pkgs; [
    claude-agent-acp
  ];
}
