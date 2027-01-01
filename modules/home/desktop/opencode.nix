{ lib, pkgs, ... }:

{
  programs.opencode.settings.mcp.servers.agent-desktop = {
    type = "local";
    command = [
      (lib.getExe pkgs.agent-desktop)
      "mcp"
    ];
  };
}
