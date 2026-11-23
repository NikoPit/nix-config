{
  config,
  lib,
  pkgs,
  ...
}:

{
  options.personal.greetd.sessionCommand = lib.mkOption {
    type = lib.types.str;
    description = "The command greetd uses to start the user session.";
  };

  config.services.greetd = {
    enable = true;

    settings = {
      default_session = {
        command = "${lib.getExe pkgs.tuigreet} --time --remember --cmd ${config.personal.greetd.sessionCommand}";
        user = "greeter";
      };

      initial_session = {
        command = config.personal.greetd.sessionCommand;
        user = config.personal.user.name;
      };
    };
  };
}
