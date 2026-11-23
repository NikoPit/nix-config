{ lib, pkgs, ... }:

{
  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  personal.greetd.sessionCommand = lib.getExe' pkgs.hyprland "start-hyprland";
}
