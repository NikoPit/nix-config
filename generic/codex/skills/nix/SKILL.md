---
name: nix
description: Instructions for editing Nix code. Use whenever editing any Nix code.
---

- When adding a Nix option that shares a prefix with an existing option, group the related options under one attribute set. For example, when adding `programs.ghostty.settings` alongside `programs.ghostty.package`, rewrite the existing assignment as part of the shared set:

  ```nix
  programs.ghostty = {
    package = ...;
    settings = ...;
  };
  ```

- After editing Nix code, format the changed files with `nixfmt`. If `nixfmt` is not installed, run `nix shell nixpkgs#nixfmt -c nixfmt <changed-files>`.
