{ config, ... }:

{
  programs.nh = {
    enable = true;
    flake = config.personal.flakeDirectory;
  };
}
