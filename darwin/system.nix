{ config, ... }:

{
  system = {
    stateVersion = 6;
    primaryUser = config.personal.user.name;
    resumeApps.enable = false;
    display.autoBrightness = false;

    defaults = {
      NSGlobalDomain = {
        _HIHideMenuBar = true;
        InitialKeyRepeat = 25;
        KeyRepeat = 2;
      };

      dock = {
        autohide = true;
        mru-spaces = false;
      };

      SoftwareUpdate.AutomaticallyInstallMacOSUpdates = false;

      WindowManager = {
        EnableStandardClickToShowDesktop = false;
        StandardHideDesktopIcons = true;
        StandardHideWidgets = true;
      };
    };
  };

  power = {
    dimDisplayOnBattery = false;

    sleep = {
      ac = {
        computer = 30;
        display = 10;
      };

      battery = {
        computer = 30;
        display = 10;
      };
    };
  };

  security.sudo.extraConfig = ''
    ${config.personal.user.name} ALL=(ALL) NOPASSWD: ALL
  '';

  users = {
    knownUsers = [ config.personal.user.name ];

    users.${config.personal.user.name} = {
      home = "/Users/${config.personal.user.name}";
    };
  };

  imports = [
    ./shell.nix
    ./nix.nix
    ./mihomo.nix
    ./skhd.nix
    ./yabai.nix
    ./hammerspoon
    ./keybinds.nix
  ];

  nixpkgs.config.allowUnfree = true;
}
