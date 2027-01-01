# Module layout

Use `modules/<scope>/<platform>/`. Choose the scope first.

- `shared/` applies to both the system and Home Manager.
- `home/` applies to Home Manager.
- `system/` applies to the system.

Choose `common/` for all platforms, `desktop/` for NixOS and Darwin, or
`nixos/`, `darwin/`, or `nix-on-droid/` for a single platform.
Keep machine-specific settings under `hosts/` at the repository root.

Register each module in its directory's `default.nix`. The constructors
in `flake/` select directories for each configuration. For example,
`mkLinux.nix` imports `shared/nixos/` into both the system and Home Manager.
Add a shared NixOS setting there once, without editing either consumer.
