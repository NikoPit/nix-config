{ lib, pkgs, ... }:

{
  programs.mistral-vibe.settings.mcp_servers = [
    {
      name = "agent-desktop";
      transport = "stdio";
      command = lib.getExe pkgs.agent-desktop;
      args = [ "mcp" ];
    }
  ];
}
