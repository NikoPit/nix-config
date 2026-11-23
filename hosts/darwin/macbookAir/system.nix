{ config, ... }:

{
  nixpkgs.hostPlatform = "aarch64-darwin";

  users.users.${config.personal.user.name} = {
    uid = 501;
    gid = 20;
  };
}
