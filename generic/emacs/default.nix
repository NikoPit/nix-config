{ config, lib, ... }:

let
  colorKeys = [
    "base00"
    "base01"
    "base02"
    "base03"
    "base04"
    "base05"
    "base06"
    "base07"
    "base08"
    "base09"
    "base0A"
    "base0B"
    "base0C"
    "base0D"
    "base0E"
    "base0F"
  ];
  stylixColorsElisp = lib.concatMapStringsSep " " (
    k: "(${k} . \"#${config.lib.stylix.colors.${k}}\")"
  ) colorKeys;
in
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
        spacious-padding
        dimmer

        highlight-defined
        highlight-quoted
        highlight-numbers

        rust-mode
        nix-mode
      ];

    extraConfig = ''
      (defvar roxy/stylix-colors '(${stylixColorsElisp}))
      (defun roxy/stylix-color (name) (alist-get name roxy/stylix-colors))
    ''
    + builtins.readFile ./init.el;
  };
}
