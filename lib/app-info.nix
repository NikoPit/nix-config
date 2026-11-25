{ lib, pkgs, ... }:

let
  ghostty = {
    name = "Ghostty";
    linux.executable = "ghostty";
    darwin = {
      appBundle = "Ghostty.app";
      processName = "ghostty";
      newWindowAppleScript = "tell application id \"com.mitchellh.ghostty\" to new window";
      yabaiApp = "^Ghostty$";
    };
  };

  applications = {
    ghostty = ghostty;
    ghostty-bin = ghostty;
    qq = {
      name = "QQ";
      linux.executable = "qq";
      darwin = {
        appBundle = "QQ.app";
        processName = "QQ";
        newWindowAppleScript = null;
        yabaiApp = "^QQ$";
      };
    };
  };

  getAppInfo =
    package:
    let
      pname = package.pname or (lib.getName package);
      info =
        applications.${pname} or (throw "No application metadata registered for package `${pname}`.");
    in
    info
    // {
      launchCommand =
        if pkgs.stdenv.hostPlatform.isDarwin then
          let
            appPath = lib.escapeShellArg "${package}/Applications/${info.darwin.appBundle}";
            openCommand = "/usr/bin/open -na ${appPath}";
            processName = info.darwin.processName;
            newWindowAppleScript = info.darwin.newWindowAppleScript;
            launchCommand =
              if newWindowAppleScript == null then
                openCommand
              else
                toString (
                  pkgs.writeShellScript "${lib.toLower info.name}-launch-window" ''
                    yabai=${lib.getExe pkgs.yabai}
                    jq=${lib.getExe pkgs.jq}

                    # Get the focused space.
                    focused_space="$($yabai -m query --spaces --space | $jq -r '.index')" || {
                      ${openCommand}
                      exit 0
                    }

                    # Add a one-shot rule for the app to open on that space.
                    "$yabai" -m rule --add --one-shot \
                      ${lib.escapeShellArg "app=${info.darwin.yabaiApp}"} \
                      "space=$focused_space" || {
                      ${openCommand}
                      exit 0
                    }

                    # Open the actual app.
                    if /usr/bin/pgrep -x ${lib.escapeShellArg processName} >/dev/null 2>&1; then
                      /usr/bin/osascript -e ${lib.escapeShellArg newWindowAppleScript} || ${openCommand}
                    else
                      ${openCommand}
                    fi
                  ''
                );
          in
          launchCommand
        else
          lib.getExe' package info.linux.executable;
    };
in
{
  _module.args.getAppInfo = getAppInfo;
}
