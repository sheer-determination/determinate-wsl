{ inputs, settings }:
let
  dir = ./hosts;
  entries = builtins.readDir dir;
  names = builtins.attrNames entries;
  hostFiles =
    builtins.filter (
      name: entries.${name} == "regular" && builtins.match ".*\\.nix" name != null
    ) names;

  toHost =
    name:
    {
      name = builtins.substring 0 (builtins.stringLength name - 4) name;
      value = import (dir + "/${name}") { inherit inputs settings; };
    };
in
builtins.listToAttrs (map toHost hostFiles)
