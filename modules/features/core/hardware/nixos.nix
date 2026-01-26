# Hardware feature wrapper (keeps hardware-configuration.nix unchanged)

{ ... }:
{
  flake.modules.nixos.hardware =
    { ... }:
    {
      imports = [ ./hardware-configuration.nix ];
    };
}
