{
  config,
  lib,
  settings,
  ...
}:

let
  keybinds = config.home-manager.users.${settings.user.name}.keybinds;

  modifierNames = {
    SUPER = "cmd";
    CTRL = "ctrl";
    ALT = "alt";
    SHIFT = "shift";
  };

  keyNames = {
    EQUAL = "0x18";
    MINUS = "0x1B";
  };

  toSkhdBind =
    keybind:
    let
      modifiers = map (modifier: modifierNames.${modifier}) keybind.combo.mods;
      key = keyNames.${keybind.combo.key} or (lib.toLower keybind.combo.key);
      hotkey = if modifiers == [ ] then key else "${lib.concatStringsSep " + " modifiers} - ${key}";
    in
    "${hotkey} : ${keybind.action.exec}";
in
{
  services.skhd = {
    enable = true;
    skhdConfig = lib.concatMapStringsSep "\n" toSkhdBind keybinds;
  };
}
