{
  sops.templates.mihomoConfig = {
    owner = "root";
    group = "root";
    restartUnits = [ "mihomo.service" ];
  };

  # Allows the Meta interface for mihomo TUN
  networking.firewall = {
    trustedInterfaces = [ "Meta" ];
    checkReversePath = false;
  };

  services.mihomo.tunMode = true;
}
