{ pkgs, ... }:
{
  nix = {
    package = pkgs.lixPackageSets.stable.lix;

    settings = {
      warn-dirty = false;
      experimental-features = [
        "nix-command"
        "flakes"
      ];

      substituters = [
        "https://mirrors.ustc.edu.cn/nix-channels/store"
        "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store"
      ];
    };

    gc = {
      automatic = true;
      dates = "daily";
    };
  };

  nixpkgs.config.allowUnfree = true;
}
