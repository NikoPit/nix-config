{
  system.stateVersion = "25.05";
  security.sudo.wheelNeedsPassword = false;
  programs.command-not-found.enable = false;

  documentation = {
    man.enable = false;
    nixos.enable = false;
  };
}
