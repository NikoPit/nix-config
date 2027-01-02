{ config, ... }:

{
  plugins = {
    treesitter.grammarPackages = [
      config.plugins.treesitter.package.builtGrammars.wgsl
    ];

    lsp.servers.wgsl_analyzer.enable = true;
  };
}
