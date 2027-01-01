{
  imports = [
    ./git.nix
    ./fastfetch.nix
    ./direnv.nix
    ./shell-hooks.nix
    ./fish.nix
    ./nh.nix
    ./syncthing.nix

    ./apps.nix

    ./yazi.nix

    ./sops-home.nix

    ./nixvim
    ./emacs
    ./agent
  ];
}
