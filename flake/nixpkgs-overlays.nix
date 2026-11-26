inputs: final: prev:

builtins.mapAttrs
  (
    name: source:
    (import source {
      system = final.stdenv.hostPlatform.system;
      config = prev.config;
    }).${name}
  )
  {
    agent-desktop = inputs.agentDesktopNixpkgs;
    concord-tui = inputs.concordNixpkgs;
    qq = inputs.qqNixpkgs;
    steam = inputs.steamNixpkgs;
  }
