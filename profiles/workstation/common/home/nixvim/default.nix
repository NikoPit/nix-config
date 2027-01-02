{ inputs, ... }:

{
  programs.nixvim = {
    enable = true;
    defaultEditor = true;

    imports = [
      ./bufferline.nix
      ./keymaps.nix
      ./lsp.nix
      ./lang
      ./terminal.nix
      ./misc.nix
      ./completion.nix
      ./diagnostic.nix
      ./treesitter.nix
      ./telescope.nix
      ./auto-format.nix
    ];
  };

  imports = [
    inputs.nixvim.homeModules.nixvim
    ./stylix.nix
  ];
}
