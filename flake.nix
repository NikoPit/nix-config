{
  description = "System config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    mistralVibeNixpkgs.url = "github:NikoPit/nixpkgs/update/mistral-vibe-3.2.3";

    codexNixpkgs.url = "github:NixOS/nixpkgs/pull/601122/head";

    concordNixpkgs.url = "github:NikoPit/nixpkgs/concord-tui-darwin-cacert";

    qqNixpkgs.url = "github:NikoPit/nixpkgs/codex/qq-update-7.0.3";

    hammerspoonNixpkgs.url = "github:NixOS/nixpkgs/pull/571175/head";

    steamNixpkgs.url = "github:NixOS/nixpkgs/pull/584663/head";

    t3codeNixpkgs.url = "github:NixOS/nixpkgs/pull/555921/head";

    homeManager = {
      url = "github:NikoPit/home-manager/pr-stack";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixDarwin = {
      url = "github:NikoPit/nix-darwin/pr-stack";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixvim.url = "github:nix-community/nixvim";

    neteaseNixpkgs.url = "github:NikoPit/nixpkgs/codex/netease-cloud-music";

    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sopsNix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    firefoxAddons = {
      url = "gitlab:rycee/nur-expressions?dir=pkgs/firefox-addons";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixcraft = {
      url = "github:loystonpais/nixcraft";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixOnDroid = {
      url = "github:nix-community/nix-on-droid";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "homeManager";
    };

    rxwpe = {
      url = "github:NikoPit/rxwpe";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    yaziMacPicker = {
      url = "github:NikoPit/yazi-mac-picker";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, ... }@inputs:
    let
      mkNixos = import ./flake/mkNixos.nix inputs;
      mkNixOnDroid = import ./flake/mkNixOnDroid.nix inputs;
      mkDarwin = import ./flake/mkDarwin.nix inputs;

      systems = [
        "aarch64-darwin"
        "x86_64-darwin"
        "aarch64-linux"
        "x86_64-linux"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = [ pkgs.nixfmt ];
        };
      });

      darwinConfigurations = {
        macbookAir = mkDarwin "macbookAir" [
          "base"
          "workstation"
          "desktop"
        ];
      };

      nixosConfigurations = {
        elysiapc = mkNixos "elysiapc" [
          "base"
          "workstation"
          "desktop"
          "gaming"
        ];
      };

      nixOnDroidConfigurations = {
        huaweiPad = mkNixOnDroid "huaweiPad" [
          "base"
          "workstation"
        ];
        vivoPhone = mkNixOnDroid "vivoPhone" [
          "base"
          "workstation"
        ];
      };
    };
}
