{
  system = {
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
}
