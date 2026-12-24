{ pkgs, ... }:

{
  home.packages = with pkgs; [
    qbittorrent
    obs-studio
  ];
}
