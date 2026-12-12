{ lib, pkgs, ... }:

{
  programs.claude-code.mcpServers.agent-desktop = {
    command = lib.getExe pkgs.agent-desktop;
    args = [ "mcp" ];
  };
}
