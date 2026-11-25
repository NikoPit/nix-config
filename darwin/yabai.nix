{
  config,
  lib,
  pkgs,
  ...
}:

let
  yabai = lib.getExe config.services.yabai.package;
  globalModifier = config.home-manager.users.${config.personal.user.name}.globalModifier;
  bind = mods: key: command: {
    combo = { inherit mods key; };
    action.exec = command;
  };
in
{
  services.yabai = {
    enable = true;
    enableScriptingAddition = true;
    config = {
      layout = "bsp";
      focus_follows_mouse = "autofocus";

      window_gap = 10;

      top_padding = 20;
      bottom_padding = 20;
      left_padding = 20;
      right_padding = 20;
    };

    extraConfig = ''
      set -eu

      # Ensure nine workspaces exist before application autostarts run.
      space_count="$(${yabai} -m query --spaces | ${lib.getExe pkgs.jq} 'length')"
      while [ "$space_count" -lt 9 ]; do
        if ! ${yabai} -m space --create; then
          echo "yabai: failed to create space $((space_count + 1))" >&2
          exit 1
        fi

        target_index=$((space_count + 1))
        attempts=0
        until ${yabai} -m query --spaces --space "$target_index" >/dev/null 2>&1; do
          attempts=$((attempts + 1))
          if [ "$attempts" -ge 100 ]; then
            echo "yabai: timed out waiting for space $target_index" >&2
            exit 1
          fi
          ${lib.getExe' pkgs.coreutils "sleep"} 0.1
        done

        space_count="$target_index"
      done
    '';
  };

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

    (bind [ globalModifier ] "1" "${yabai} -m space --focus 1")
    (bind [ globalModifier ] "2" "${yabai} -m space --focus 2")
    (bind [ globalModifier ] "3" "${yabai} -m space --focus 3")
    (bind [ globalModifier ] "4" "${yabai} -m space --focus 4")
    (bind [ globalModifier ] "5" "${yabai} -m space --focus 5")
    (bind [ globalModifier ] "6" "${yabai} -m space --focus 6")
    (bind [ globalModifier ] "7" "${yabai} -m space --focus 7")
    (bind [ globalModifier ] "8" "${yabai} -m space --focus 8")
    (bind [ globalModifier ] "9" "${yabai} -m space --focus 9")
  ];
}
