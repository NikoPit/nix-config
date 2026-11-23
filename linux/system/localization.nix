let
  regionalFormat = "zh_CN.UTF-8";
in
{
  time.timeZone = "Asia/Shanghai";

  i18n = {
    defaultLocale = "en_US.UTF-8";

    extraLocaleSettings = {
      LC_ADDRESS = regionalFormat;
      LC_IDENTIFICATION = regionalFormat;
      LC_MEASUREMENT = regionalFormat;
      LC_MONETARY = regionalFormat;
      LC_NAME = regionalFormat;
      LC_NUMERIC = regionalFormat;
      LC_PAPER = regionalFormat;
      LC_TELEPHONE = regionalFormat;
      LC_TIME = regionalFormat;
    };
  };
}
