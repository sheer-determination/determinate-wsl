# SSH feature (system)

{ ... }:
{
  flake.modules.nixos.ssh =
    { ... }:
    {
      # System-level SSH agent
      programs.ssh.startAgent = true;
    };
}
