{ lib, pkgs, ... }:

let
  ghostty = {
    name = "Ghostty";
    linux.executable = "ghostty";
    darwin = {
      appBundle = "Ghostty.app";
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
          "/usr/bin/open -na ${lib.escapeShellArg "${package}/Applications/${info.darwin.appBundle}"}"
        else
          lib.getExe' package info.linux.executable;
    };
in
{
  _module.args.getAppInfo = getAppInfo;
}
