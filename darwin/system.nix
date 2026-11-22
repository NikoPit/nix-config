{ settings, ... }:

{
  system = {
    stateVersion = 6;
    primaryUser = settings.user.name;

    defaults = {
      NSGlobalDomain = {
        InitialKeyRepeat = 34;
        KeyRepeat = 3;
      };

      dock.autohide = true;

      WindowManager = {
        EnableStandardClickToShowDesktop = false;
        StandardHideDesktopIcons = true;
        StandardHideWidgets = true;
      };
    };
  };

  power.sleep.computer = 30;

  users = {
    knownUsers = [ settings.user.name ];

    users.${settings.user.name} = {
      home = "/Users/${settings.user.name}";
    };
  };

  imports = [
    ./shell.nix
    ./nix.nix
    ./skhd.nix
    ./yabai.nix
  ];

  nixpkgs.config.allowUnfree = true;
}
