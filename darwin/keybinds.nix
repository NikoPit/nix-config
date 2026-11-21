{ lib, osConfig, ... }:

let
  yabai = lib.getExe osConfig.services.yabai.package;
  bind = mods: key: command: {
    combo = { inherit mods key; };
    action.exec = command;
  };
in
{
  keybinds = [
    (bind [ "SUPER" ] "C" "${yabai} -m window --close")
    (bind [ "SUPER" ] "V" "${yabai} -m window --toggle float")
    (bind [ "SUPER" ] "EQUAL" "${yabai} -m window --resize right:100:0")
    (bind [ "SUPER" ] "MINUS" "${yabai} -m window --resize right:-100:0")

    (bind [ "SUPER" "ALT" ] "H" "${yabai} -m window --warp west")
    (bind [ "SUPER" "ALT" ] "L" "${yabai} -m window --warp east")

    (bind [ "SUPER" ] "H" "${yabai} -m window --focus west")
    (bind [ "SUPER" ] "L" "${yabai} -m window --focus east")
    (bind [ "SUPER" ] "K" "${yabai} -m window --focus north")
    (bind [ "SUPER" ] "J" "${yabai} -m window --focus south")

    (bind [ "SUPER" ] "1" "${yabai} -m space --focus 1")
    (bind [ "SUPER" ] "2" "${yabai} -m space --focus 2")
    (bind [ "SUPER" ] "3" "${yabai} -m space --focus 3")
    (bind [ "SUPER" ] "4" "${yabai} -m space --focus 4")
    (bind [ "SUPER" ] "5" "${yabai} -m space --focus 5")
    (bind [ "SUPER" ] "6" "${yabai} -m space --focus 6")
    (bind [ "SUPER" ] "7" "${yabai} -m space --focus 7")
    (bind [ "SUPER" ] "8" "${yabai} -m space --focus 8")
    (bind [ "SUPER" ] "9" "${yabai} -m space --focus 9")
  ];
}
