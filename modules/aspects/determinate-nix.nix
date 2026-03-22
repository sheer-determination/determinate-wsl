{
  den.aspects.determinate-nix.nixos =
    { inputs, ... }:
    {
      imports = [ inputs.determinate.nixosModules.default ];
    };
}
