{ config, ... }:

{
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.${config.personal.user.name} = {
    isNormalUser = true;
    description = config.personal.user.name;
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
  };
}
