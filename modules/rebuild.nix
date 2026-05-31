{ den, ... }:
{
  den.schema.flake-system.includes = [ den.aspects.rebuild-packages ];

  den.aspects.rebuild-packages.packages =
    { pkgs, ... }: den.lib.nh.denPackages { fromFlake = true; } pkgs;
}
