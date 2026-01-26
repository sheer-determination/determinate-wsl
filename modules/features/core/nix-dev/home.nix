# Nix development feature (home-manager)

{ ... }:
{
  flake.modules.homeManager.nixDev =
    { ... }:
    {
      imports = [
        ./home-config.nix
        ./micro-lsp.nix
        ./shell-aliases.nix
      ];
    };
}
