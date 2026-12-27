{
  programs.emacs = {
    enable = true;

    extraPackages =
      epkgs: with epkgs; [
        evil
        evil-collection
        magit
        rainbow-delimiters
        apheleia
        exec-path-from-shell

        rust-mode
        nix-mode
      ];

    extraConfig = builtins.readFile ./init.el;
  };
}
