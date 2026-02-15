{ ... }:
let
  dir = ../feature-sets;
  entries = builtins.readDir dir;
  names = builtins.attrNames entries;
  nixFiles =
    builtins.filter (
      name:
      entries.${name} == "regular"
      && builtins.match ".*\\.nix" name != null
      && name != "default.nix"
      && name != "flake-parts.nix"
    ) names;
in
{
  imports = map (name: dir + "/${name}") nixFiles;
}
