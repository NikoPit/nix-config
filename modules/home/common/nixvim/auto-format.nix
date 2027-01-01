{ pkgs, ... }:

{
  plugins.conform-nvim = {
    enable = true;
    settings = {
      formatters_by_ft = {
        sh = [ "shfmt" ];
        bash = [ "shfmt" ];
        rust = [ "rustfmt" ];
      };

      format_on_save = {
        lsp_format = "fallback";
        timeout_ms = 500;
      };
    };
  };
}
