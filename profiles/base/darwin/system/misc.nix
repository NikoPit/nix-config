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

  nixpkgs.config.allowUnfree = true;
}
