{ lib, pkgs, ... }:

let
  ghostty = {
    name = "Ghostty";
    linux.executable = "ghostty";
    darwin = {
      app = "Ghostty";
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
        app = "QQ";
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
          "/usr/bin/open -a ${lib.escapeShellArg info.darwin.app}"
        else
          lib.getExe' package info.linux.executable;
    };
in
{
  _module.args.getAppInfo = getAppInfo;
}
