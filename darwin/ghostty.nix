{ pkgs, ... }:

{
  programs.ghostty = {
    package = pkgs.ghostty-bin;
    settings = {
      macos-titlebar-style = "hidden";
      quit-after-last-window-closed = true;
    };
  };
}
