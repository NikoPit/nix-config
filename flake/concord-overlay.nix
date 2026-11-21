inputs:
final: prev: {
  concord-tui = (import inputs.concordNixpkgs {
    system = final.stdenv.hostPlatform.system;
    config = prev.config;
  }).concord-tui;
}
