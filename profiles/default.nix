lib:

{ platform, profiles }:

let
  enabled = name: builtins.elem name profiles;

  # Feature directories own their imports, including any non-module helpers.
  collect =
    dir:
    let
      entries = if builtins.pathExists dir then builtins.readDir dir else { };
      isModule =
        name: type:
        (type == "regular" && lib.hasSuffix ".nix" name)
        || (type == "directory" && builtins.pathExists (dir + "/${name}/default.nix"));
    in
    lib.mapAttrsToList (name: _: dir + "/${name}") (lib.filterAttrs isModule entries);

  load =
    scope: name:
    let
      root = ./. + "/${name}";
    in
    if !builtins.pathExists (root + "/${platform}") then
      throw "Profile '${name}' does not support '${platform}'"
    else
      lib.concatMap collect [
        (root + "/common/shared")
        (root + "/common/${scope}")
        (root + "/${platform}/shared")
        (root + "/${platform}/${scope}")
      ];
in
assert lib.assertMsg (enabled "base") "Every host must explicitly select 'base'";
assert lib.assertMsg (
  enabled "desktop" -> enabled "workstation"
) "'desktop' requires 'workstation'";
assert lib.assertMsg (enabled "gaming" -> enabled "desktop") "'gaming' requires 'desktop'";
lib.genAttrs [ "system" "home" ] (scope: {
  imports = lib.concatMap (load scope) profiles;
})
