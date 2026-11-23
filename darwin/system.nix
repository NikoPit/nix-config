{ settings, ... }:

{
  system = {
    stateVersion = 6;
    primaryUser = settings.user.name;

    defaults = {
      NSGlobalDomain = {
        _HIHideMenuBar = true;
        InitialKeyRepeat = 25;
        KeyRepeat = 2;
      };

      dock.autohide = true;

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
    ${settings.user.name} ALL=(ALL) NOPASSWD: ALL
  '';

  users = {
    knownUsers = [ settings.user.name ];

    users.${settings.user.name} = {
      home = "/Users/${settings.user.name}";
    };
  };

  imports = [
    ./shell.nix
    ./nix.nix
    ./proxy.nix
    ./skhd.nix
    ./yabai.nix
    ./sops-system.nix
  ];

  nixpkgs.config.allowUnfree = true;
}
