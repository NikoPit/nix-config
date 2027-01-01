{
  config,
  getAppInfo,
  lib,
  pkgs,
  ...
}:

let
  keyToHyprland = k: if k == "PRINT" then "Print" else k;

  toLuaBind = b: {
    _args = [
      (lib.concatStringsSep " + " (b.combo.mods ++ [ (keyToHyprland b.combo.key) ]))
      (lib.generators.mkLuaInline "hl.dsp.exec_cmd(${lib.generators.toLua { } b.action.exec})")
    ];
  };

  toLuaAutostart =
    a:
    let
      launchCommand = (getAppInfo a.package).launchCommand;
    in
    if a.workspace == null then
      "hl.exec_cmd(${lib.generators.toLua { } launchCommand})"
    else
      "hl.exec_cmd(${lib.generators.toLua { } launchCommand}, { workspace = ${
        lib.generators.toLua { } a.workspace
      } })";
in
{
  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";

    settings = {
      bind =
        (import ./binds.nix {
          inherit lib;
          inherit (config) globalModifier;
        })
        ++ (map toLuaBind config.keybinds)
        ++ [
          {
            _args = [
              "${config.globalModifier} + mouse:272"
              (lib.generators.mkLuaInline "hl.dsp.window.drag()")
              { mouse = true; }
            ];
          }
          {
            _args = [
              "${config.globalModifier} + mouse:273"
              (lib.generators.mkLuaInline "hl.dsp.window.resize()")
              { mouse = true; }
            ];
          }
        ];

      animation = import ./animation.nix;

      config = {
        decoration = import ./decoration.nix;
        general = import ./general.nix;
        input.kb_options = "caps:escape";
      };

      monitor = {
        output = "";
        mode = "highrr";
        position = "auto";
        scale = 1;
      };

      on = {
        _args = [
          "hyprland.start"
          (lib.generators.mkLuaInline ''
            function()
              ${lib.concatMapStringsSep "\n" toLuaAutostart config.autostarts}
            end
          '')
        ];
      };
    };
  };
}
