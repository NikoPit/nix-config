{ pkgs, ... }:

{
  home.packages = with pkgs; [
    netease-cloud-music
    wechat
    steam
    t3code
  ];
}
