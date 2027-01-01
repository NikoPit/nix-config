# Module layout

Choose a directory by the configuration that imports the module.

- `home/` contains Home Manager modules. Put settings for every user environment in `home/common/`.
- `system/` contains NixOS, nix-darwin, and Nix-on-Droid system modules.
- `common/` contains modules imported by both system and Home Manager configurations. Use a platform subdirectory when the module only applies to one platform.

Within `home/` and `system/`, `desktop/` applies to both NixOS and Darwin.
Use `nixos/`, `darwin/`, or `nix-on-droid/` for platform-specific settings.
Keep machine-specific settings under `hosts/` at the repository root.

Register a module in the corresponding `default.nix`. The constructors in
`flake/` select the entry points for each platform. Nix-on-Droid imports
individual common system modules because its system configuration does
not use sops-nix.
