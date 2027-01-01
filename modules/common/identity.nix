{ lib, ... }:
{
  options.personal.user.name = lib.mkOption {
    type = lib.types.str;
    description = "The primary Unix account name.";
  };

  config.personal.user.name = "elysia";
}
