{
  programs.emacs = {
    enable = true;

    extraPackages =
      epkgs: with epkgs; [
        evil
        rust-mode
      ];

    extraConfig = builtins.readFile ./init.el;
  };
}
