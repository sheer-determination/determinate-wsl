{
  inputs,
  lib,
  ...
}:
{
  options.flake.lib = lib.mkOption {
    type = lib.types.attrsOf lib.types.unspecified;
    default = { };
  };

  config.flake.lib = {
    mkNixos =
      system: name:
      {
        ${name} = inputs.nixpkgs.lib.nixosSystem {
          specialArgs = {
            inherit inputs;
            vars = inputs.self.vars // { hostname = name; };
          };
          modules = [
            inputs.self.modules.nixos.${name}
            { nixpkgs.hostPlatform = lib.mkDefault system; }
          ];
        };
      };
  };
}
