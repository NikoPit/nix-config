{ config, ... }:

{
  system = {
    stateVersion = 6;
    primaryUser = config.personal.user.name;

    defaults = {
      NSGlobalDomain = {
        _HIHideMenuBar = true;
        InitialKeyRepeat = 25;
        KeyRepeat = 2;
      };

      dock.autohide = true;

      SoftwareUpdate.AutomaticallyInstallMacOSUpdates = false;

      # Workaround before #1906 merges
      CustomUserPreferences."com.apple.loginwindow".TALLogoutSavesState = false;

      WindowManager = {
        EnableStandardClickToShowDesktop = false;
        StandardHideDesktopIcons = true;
        StandardHideWidgets = true;
      };
    };
  };

  power.sleep = {
    computer = 30;
    display = 10;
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
    ./proxy.nix
    ./skhd.nix
    ./yabai.nix
  ];

  nixpkgs.config.allowUnfree = true;
}
