{ pkgs, ... }:

{
  programs.ghostty = {
    package = pkgs.ghostty-bin;

    settings.keybind = [
      "super+shift+c=copy_to_clipboard:mixed"
      "super+shift+v=paste_from_clipboard"
    ];
  };
}
