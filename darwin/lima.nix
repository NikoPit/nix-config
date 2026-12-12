{
  config,
  lib,
  pkgs,
  ...
}:

let
  username = config.personal.user.name;
  limactl = lib.getExe' pkgs.lima "limactl";
  limaConfig = (pkgs.formats.yaml { }).generate "lima.yaml" {
    vmType = "vz";
    mountType = "virtiofs";
    images = [
      {
        location = "https://github.com/nixos-lima/nixos-lima/releases/download/v0.2.2/nixos-lima-v0.2.2-aarch64.qcow2";
        arch = "aarch64";
        digest = "sha512:bfcb703cdbad28cfd27438dc009408a859f3c4f575d3598d9627ea712c66128e0fa015de2010ce42bb724abc49f45029a4fc81891fb1a04c567378a6fdf31903";
      }
    ];
    user = {
      name = username;
      uid = 1000;
      home = "/home/${username}";
    };
    mounts = [
      {
        location = config.personal.flakeDirectory;
        mountPoint = "/mnt/nix-config";
        writable = false;
      }
    ];
    containerd = {
      system = false;
      user = false;
    };
    portForwards = [
      {
        proto = "udp";
        guestPort = 68;
        guestIP = "0.0.0.0";
        ignore = true;
      }
    ];
  };
in
{
  environment.systemPackages = [
    pkgs.lima
    (pkgs.writeShellScriptBin "lima-nixos" ''
      set -eu
      if [ "$(${limactl} list --quiet lima)" = lima ]; then
        ${limactl} start lima
      else
        ${limactl} start --tty=false --name=lima ${limaConfig}
      fi
      ${limactl} shell --workdir / lima sudo nixos-rebuild switch --flake path:/mnt/nix-config#lima
    '')
  ];
}
