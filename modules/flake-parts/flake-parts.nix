{ inputs, ... }:
let
  dir = ./.;
  entries = builtins.readDir dir;
  names = builtins.attrNames entries;
  localFlakePartModules =
    builtins.map (name: dir + "/${name}") (
      builtins.filter (
        name:
        entries.${name} == "regular"
        && builtins.match ".*\\.nix" name != null
        && name != "flake-parts.nix"
      ) names
    );
in
{
  imports = [ inputs.flake-parts.flakeModules.modules ] ++ localFlakePartModules;
}
