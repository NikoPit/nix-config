{ pkgs, ... }:

{
  programs.ghostty = {
    package = pkgs.ghostty-bin;

    settings.keybind = [
      "super+equal=unbind"
      "super+minus=unbind"
      "super+c=unbind"
      "super+v=unbind"
      "super+shift+c=copy_to_clipboard:mixed"
      "super+shift+v=paste_from_clipboard"
    ];
  };
}
