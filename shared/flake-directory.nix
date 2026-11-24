{
  config,
  lib,
  options,
  ...
}:

{
  options.personal.flakeDirectory = lib.mkOption {
    type = lib.types.str;
    description = "Absolute path to the editable Nix configuration checkout.";
  };

  config.personal.flakeDirectory =
    let
      homeDirectory =
        if options ? home.homeDirectory then
          config.home.homeDirectory
        else if options ? user.home then
          config.user.home
        else
          config.users.users.${config.personal.user.name}.home;
    in
    "${homeDirectory}/nix";
}
