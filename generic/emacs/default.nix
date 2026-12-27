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
        aggressive-indent
        dimmer

        highlight-defined
        highlight-quoted
        highlight-numbers

        rust-mode
        nix-mode
      ];

    extraConfig = builtins.readFile ./init.el;
  };
}
