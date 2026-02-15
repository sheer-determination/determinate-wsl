{ inputs, ... }:
{
  imports = [
    inputs.flake-parts.flakeModules.modules
    ./lib.nix
    ./devshell.nix
  ];

  systems = [ "x86_64-linux" ];
}
