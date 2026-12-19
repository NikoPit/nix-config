{
  programs.emacs = {
    enable = true;

    extraPackages =
      epkgs: with epkgs; [
        evil
        rust-mode
        evil-collection
        magit
      ];

    extraConfig = builtins.readFile ./init.el;
  };
}
