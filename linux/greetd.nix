{
  greeterSession,
  config,
  lib,
  pkgs,
  ...
}:

{
  services.greetd = {
    enable = true;

    settings = {
      default_session = {
        command = "${lib.getExe pkgs.tuigreet} --time --remember --cmd ${greeterSession}";
        user = "greeter";
      };

      initial_session = {
        command = greeterSession;
        user = config.personal.user.name;
      };
    };
  };
}
