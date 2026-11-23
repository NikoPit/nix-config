{ config, ... }:

{
  users.users.${config.personal.user.name}.shell = config.programs.fish.package;

  programs = {
    fish.enable = true;
  };
}
