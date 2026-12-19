{
  programs.emacs = {
    enable = true;

    extraPackages =
      epkgs: with epkgs; [
        evil
        rust-mode
        evil-collection
      ];

    extraConfig = builtins.readFile ./init.el;
  };
}
