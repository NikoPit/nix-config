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
            newWindowCommand =
              if newWindowAppleScript == null then
                null
              else
                "/usr/bin/osascript -e ${lib.escapeShellArg newWindowAppleScript}";
          in
          if processName != null && newWindowCommand != null then
            "if /usr/bin/pgrep -x ${lib.escapeShellArg processName} >/dev/null 2>&1; then ${newWindowCommand}; else ${openCommand}; fi"
          else
            openCommand
        else
          lib.getExe' package info.linux.executable;
    };
in
{
  _module.args.getAppInfo = getAppInfo;
}
