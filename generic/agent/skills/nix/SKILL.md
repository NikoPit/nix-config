---
name: nix
description: Instructions for working with Nix. Use this skill for any task involving Nix.
---

- Before writing an activation script, shell hook, or other imperative setup code, check whether Home Manager, nix-darwin, or NixOS already provides a declarative option for the required behavior. Prefer the existing option and avoid custom scripts that reproduce built-in functionality. Add imperative code only when no suitable option exists, and keep it limited to the behavior the module cannot express.

- When adding a Nix option that shares a prefix with an existing option, group the related options under one attribute set. For example, when adding `programs.ghostty.settings` alongside `programs.ghostty.package`, rewrite the existing assignment as part of the shared set:

  ```nix
  programs.ghostty = {
    package = ...;
    settings = ...;
  };
  ```

- Leave a blank line between a Nix module's function argument declaration and its body:

  ```nix
  { lib, ... }:

  {
    enabled = lib.mkDefault true;
  }
  ```

- Use `lib.getExe pkgs.foo` or `lib.getExe' pkgs.foo "foo"` to refer to a package executable instead of `${pkgs.foo}/bin/foo`.

- After editing Nix code, format the changed files with `nixfmt`. If `nixfmt` is not installed, run `nix shell nixpkgs#nixfmt -c nixfmt <changed-files>`.
