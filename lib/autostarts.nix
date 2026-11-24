{ lib, ... }:

{
  options.autostarts = lib.mkOption {
    type = lib.types.listOf (
      lib.types.submodule {
        options = {
          package = lib.mkOption {
            type = lib.types.package;
            description = "Package to launch when the desktop session starts.";
          };

          workspace = lib.mkOption {
            type = lib.types.nullOr lib.types.str;
            default = null;
            description = "Workspace to place the launched window on.";
          };
        };
      }
    );

    default = [ ];
    description = ''
      Applications to launch when the desktop session starts. On macOS, entries
      also run when Home Manager loads new or changed launchd agents during activation.
    '';
  };
}
