{ pkgs, ... }:

{
  home.packages = [ pkgs.qq ];

  autostarts = [
    {
      package = pkgs.qq;
      workspace = "9";
    }
  ];
}
