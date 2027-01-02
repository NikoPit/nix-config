{
  config,
  getAppInfo,
  lib,
  osConfig,
  pkgs,
  ...
}:

let
  yabai = lib.getExe osConfig.services.yabai.package;
  needsYabai = lib.any (autostart: autostart.workspace != null) config.autostarts;

  toAgent =
    index: autostart:
    let
      appInfo = getAppInfo autostart.package;
      name = "autostart-${toString index}";
      script = pkgs.writeShellScript name ''
        set -eu

        ${lib.optionalString (autostart.workspace != null) ''
          attempts=0
          until ${yabai} -m query --spaces --space ${lib.escapeShellArg autostart.workspace} >/dev/null 2>&1; do
            attempts=$((attempts + 1))
            if [ "$attempts" -ge 300 ]; then
              echo ${lib.escapeShellArg "${appInfo.name}: timed out waiting for workspace ${autostart.workspace}"} >&2
              exit 1
            fi
            ${pkgs.coreutils}/bin/sleep 0.1
          done

          ${yabai} -m rule --add --one-shot \
            ${lib.escapeShellArg "label=${name}"} \
            ${lib.escapeShellArg "app=${appInfo.darwin.yabaiApp}"} \
            ${lib.escapeShellArg "space=${autostart.workspace}"}
        ''}

        exec ${pkgs.runtimeShell} -c ${lib.escapeShellArg appInfo.launchCommand}
      '';
    in
    lib.nameValuePair name {
      enable = true;
      domain = "gui";
      config = {
        ProgramArguments = [ "${script}" ];
        RunAtLoad = true;
        KeepAlive = false;
        LimitLoadToSessionType = "Aqua";
        WorkingDirectory = config.home.homeDirectory;
      };
    };
in
{
  assertions = [
    {
      assertion = !needsYabai || osConfig.services.yabai.enable;
      message = "Autostart workspace placement requires services.yabai.enable on macOS.";
    }
  ];

  launchd.agents = builtins.listToAttrs (lib.imap0 toAgent config.autostarts);
}
