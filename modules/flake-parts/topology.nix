{ inputs, ... }:
let
  settings = import ../configuration/settings.nix;
  hosts = import ../configuration/hosts.nix { inherit inputs settings; };

  mkHost =
    host:
    inputs.nixpkgs.lib.nixosSystem {
      system = host.system;
      specialArgs = {
        inherit inputs;
        vars = host.vars;
      };
      modules = host.modules;
    };
in
{
  flake.nixosConfigurations = builtins.mapAttrs (_: mkHost) hosts;
}
