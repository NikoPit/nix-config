{ lib, pkgs, ... }:

{
  programs.codex.settings.mcp_servers.agent-desktop = {
    command = lib.getExe pkgs.agent-desktop;
    args = [ "mcp" ];
  };
}
