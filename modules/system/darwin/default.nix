{ config, ... }:

{
  system = {
    stateVersion = 6;
    primaryUser = config.personal.user.name;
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
    ./settings.nix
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
