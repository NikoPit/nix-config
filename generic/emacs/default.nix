{
  programs.emacs = {
    enable = true;

    extraPackages =
      epkgs: with epkgs; [
        evil
      ];

    extraConfig = builtins.readFile ./init.el;
  };
}
