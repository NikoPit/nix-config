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
    codex = inputs.codexNixpkgs;
    concord-tui = inputs.concordNixpkgs;
    hammerspoon = inputs.hammerspoonNixpkgs;
    mistral-vibe = inputs.mistralVibeNixpkgs;
    netease-cloud-music = inputs.neteaseNixpkgs;
    qq = inputs.qqNixpkgs;
    steam = inputs.steamNixpkgs;
    t3code = inputs.t3codeNixpkgs;
  }
