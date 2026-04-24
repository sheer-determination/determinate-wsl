{ inputs, ... }:
{
  den.aspects.determinate.nixos = {
    imports = [ inputs.determinate.nixosModules.default ];
  };
}
