# Flake module for NixOS configuration
# Uses flake-parts to organize the NixOS system configuration

{ inputs, self, ... }:
{
  flake =
    let
      baseVars = import ../vars;
      hosts = import ../hosts { inherit self baseVars; };
      mkHost =
        host:
        inputs.nixpkgs.lib.nixosSystem {
          system = host.system;
          specialArgs = {
            vars = host.vars;
            inherit inputs;
          };
          modules = host.modules;
        };
    in
    {
      nixosConfigurations = builtins.mapAttrs (_: mkHost) hosts;
    };
}
