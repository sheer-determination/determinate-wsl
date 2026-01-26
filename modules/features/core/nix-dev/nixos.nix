# Nix development feature (system)

{ ... }:
{
  flake.modules.nixos.nixDev =
    { ... }:
    {
      imports = [ ./packages.nix ];
    };
}
