{
  pkgs,
  config,
  ...
}:

let
  yaml = pkgs.formats.yaml { };
  domesticNameserver = [
    "223.5.5.5"
    "119.29.29.29"
  ];

  # Use domestically reachable DoH as fallback: the previous 1.1.1.1/dns.google
  # DoH are unreachable from mainland China, so any non-CN IP resolved by the
  # primary nameserver (e.g. subscription domain behind Cloudflare) triggered
  # the fallback-filter and failed, breaking proxy-provider pulls.
  fallbackNameserver = [
    "https://doh.pub/dns-query"
    "https://dns.alidns.com/dns-query"
  ];

  dengtaToken = config.sops.placeholder.dengta-token;
  dengtaUrl = "https://sub.uw23.online/kuaishou/${dengtaToken}";

  mkProvider = name: url: {
    type = "http";
    inherit url;
    path = "./providers/${name}.yaml";
    interval = 300;
    proxy = "DIRECT";

    health-check = {
      enable = true;
      url = "https://cp.cloudflare.com";
      interval = 300;
    };
  };

  mihomoConfig = yaml.generate "mihomo-config.yaml" {
    mode = "rule";
    external-controller = "127.0.0.1:9090";

    dns = {
      enable = true;
      listen = "0.0.0.0:1053";
      enhanced-mode = "redir-host";

      default-nameserver = domesticNameserver;
      proxy-server-nameserver = domesticNameserver;
      nameserver = [
        "https://dns.alidns.com/dns-query"
        "https://doh.pub/dns-query"
      ];
      fallback = fallbackNameserver;
      fallback-filter = {
        geoip = true;
        geoip-code = "CN";
      };
    };

    tun = {
      enable = true;
      stack = "system";
      auto-route = true;
      auto-detect-interface = true;
      dns-hijack = [ "any:53" ];
    };

    sniffer = {
      enable = true;
      force-dns-mapping = true;
      parse-pure-ip = true;
      override-destination = false;
      sniff = {
        TLS = { };
        QUIC = { };
      };
    };

    proxy-providers = {
      dengta = mkProvider "dengta" dengtaUrl;
    };

    proxy-groups = [
      {
        name = "AUTO";
        type = "url-test";
        use = [ "dengta" ];
        url = "https://cp.cloudflare.com";
        interval = 1;
        tolerance = 30;
      }

      {
        name = "MANUAL";
        type = "select";
        use = [ "dengta" ];
        proxies = [
          "AUTO"
          "DIRECT"
        ];
      }

      {
        name = "FINAL";
        type = "select";
        proxies = [
          "MANUAL"
          "AUTO"
          "DIRECT"
        ];
      }
    ];

    rules = [
      # Cloudflare Tunnel connects to edge IPs over QUIC or HTTP/2.
      "AND,((DST-PORT,7844),(IP-CIDR,198.41.192.0/24)),DIRECT"
      "AND,((DST-PORT,7844),(IP-CIDR,198.41.200.0/24)),DIRECT"
      "AND,((DST-PORT,7844),(IP-CIDR6,2606:4700:a0::/64)),DIRECT"
      "AND,((DST-PORT,7844),(IP-CIDR6,2606:4700:a8::/64)),DIRECT"
      "AND,((DST-PORT,7844),(DOMAIN-SUFFIX,cftunnel.com)),DIRECT"

      "DOMAIN-SUFFIX,fishonmc.net,DIRECT"
      "DOMAIN-SUFFIX,e-flowcode.cc,DIRECT"
      "DOMAIN-SUFFIX,harrys.gg,DIRECT"
      "DOMAIN-SUFFIX,aliyun.com,DIRECT"

      "GEOIP,CN,DIRECT"
      "MATCH,FINAL"
    ];
  };
in
{
  sops = {
    secrets = {
      dengta-token = { };
    };

    templates.mihomoConfig = {
      content = builtins.readFile mihomoConfig;
      mode = "0400";
    };
  };

  services.mihomo = {
    enable = true;
    configFile = config.sops.templates.mihomoConfig.path;
    webui = pkgs.zashboard;
  };
}
