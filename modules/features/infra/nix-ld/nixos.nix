# nix-ld feature (system-level configuration)

{ ... }:
{
  flake.modules.nixos.nixLd =
    { vars, ... }:
    {
      imports = [ ./config.nix ];

      # VSCode/VSCodium Remote-WSL support
      programs.nix-ld.dev.enable = true;

      # nix-ld config for VSCode server environment
      nix-ld-config = {
        enable = true;
        user = vars.username;
      };
    };
}
