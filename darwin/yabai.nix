{
  config,
  lib,
  settings,
  ...
}:

let
  yabai = lib.getExe config.services.yabai.package;
  bind = mods: key: command: {
    combo = { inherit mods key; };
    action.exec = command;
  };
in
{
  services.yabai = {
    enable = true;
    config = {
      layout = "bsp";
      focus_follows_mouse = "autofocus";
    };
  };

  home-manager.users.${settings.user.name}.keybinds = [
    (bind [ "ALT" ] "C" "${yabai} -m window --close")
    (bind [ "ALT" ] "V" "${yabai} -m window --toggle float")
    (bind [ "ALT" ] "EQUAL" "${yabai} -m window --resize right:100:0")
    (bind [ "ALT" ] "MINUS" "${yabai} -m window --resize right:-100:0")

    (bind [ "ALT" "SHIFT" ] "H" "${yabai} -m window --warp west")
    (bind [ "ALT" "SHIFT" ] "L" "${yabai} -m window --warp east")

    (bind [ "ALT" ] "H" "${yabai} -m window --focus west")
    (bind [ "ALT" ] "L" "${yabai} -m window --focus east")
    (bind [ "ALT" ] "K" "${yabai} -m window --focus north")
    (bind [ "ALT" ] "J" "${yabai} -m window --focus south")

    (bind [ "ALT" ] "1" "${yabai} -m space --focus 1")
    (bind [ "ALT" ] "2" "${yabai} -m space --focus 2")
    (bind [ "ALT" ] "3" "${yabai} -m space --focus 3")
    (bind [ "ALT" ] "4" "${yabai} -m space --focus 4")
    (bind [ "ALT" ] "5" "${yabai} -m space --focus 5")
    (bind [ "ALT" ] "6" "${yabai} -m space --focus 6")
    (bind [ "ALT" ] "7" "${yabai} -m space --focus 7")
    (bind [ "ALT" ] "8" "${yabai} -m space --focus 8")
    (bind [ "ALT" ] "9" "${yabai} -m space --focus 9")
  ];
}
