{
  config,
  lib,
  pkgs,
  ...
}:

{
  programs.antigravity-cli = {
    enable = true;
    mutableSettings = true;

    context.AGENTS = builtins.replaceStrings [ "@flakeDirectory@" ] [ config.personal.flakeDirectory ] (
      builtins.readFile ./AGENTS.md
    );
    skills = ./skills;

    settings = {
      agentMode = "accept-edits";
      allowNonWorkspaceAccess = true;
      enableTerminalSandbox = false;
      toolPermission = "always-proceed";

      context.fileName = [ "AGENTS.md" ];
    };

    mcpServers.playwright = {
      command = lib.getExe pkgs.playwright-mcp;
      args = [
        "--headless"
        "--isolated"
      ];
    };
  };
}
