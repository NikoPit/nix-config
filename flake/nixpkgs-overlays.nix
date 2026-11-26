inputs: final: prev: {
  agent-desktop =
    (import inputs.agentDesktopNixpkgs {
      system = final.stdenv.hostPlatform.system;
      config = prev.config;
    }).agent-desktop;

  concord-tui =
    (import inputs.concordNixpkgs {
      system = final.stdenv.hostPlatform.system;
      config = prev.config;
    }).concord-tui;

  qq =
    (import inputs.qqNixpkgs {
      system = final.stdenv.hostPlatform.system;
      config = prev.config;
    }).qq;
}
