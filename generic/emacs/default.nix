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
        envrc
        exec-path-from-shell

        rust-mode
        nix-mode
      ];

    extraConfig = builtins.readFile ./init.el;
  };
}
