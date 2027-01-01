{ config, ... }:

{
  programs.fish.enable = true;

  environment.shells = [ config.programs.fish.package ];

  users.users.${config.personal.user.name}.shell = config.programs.fish.package;
}
