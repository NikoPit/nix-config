{ config, lib, ... }:

let
  yabai = lib.getExe config.services.yabai.package;
  globalModifier = config.home-manager.users.${config.personal.user.name}.globalModifier;
  bind = mods: key: command: {
    combo = { inherit mods key; };
    action.exec = command;
  };
in
{
  system.keyboard.shortcuts.missionControl.switchToDesktop =
    lib.genAttrs (map toString (lib.range 1 9))
      (key: {
        inherit key;
        mods = [ "option" ];
      });

  home-manager.users.${config.personal.user.name}.keybinds = [
    (bind [ globalModifier ] "C" "${yabai} -m window --close")
    (bind [ globalModifier ] "V" "${yabai} -m window --toggle float")
    (bind [ globalModifier ] "EQUAL" "${yabai} -m window --resize right:100:0")
    (bind [ globalModifier ] "MINUS" "${yabai} -m window --resize right:-100:0")

    (bind [ globalModifier "SUPER" ] "H" "${yabai} -m window --warp west")
    (bind [ globalModifier "SUPER" ] "L" "${yabai} -m window --warp east")

    (bind [ globalModifier ] "H" "${yabai} -m window --focus west")
    (bind [ globalModifier ] "L" "${yabai} -m window --focus east")
    (bind [ globalModifier ] "K" "${yabai} -m window --focus north")
    (bind [ globalModifier ] "J" "${yabai} -m window --focus south")
  ];
}
