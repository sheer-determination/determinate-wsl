{ ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      formatter = pkgs.nixfmt-rfc-style;

      devShells.default = pkgs.mkShell {
        packages = with pkgs; [
          nixfmt-rfc-style
          alejandra
          git
          statix
          deadnix
          nil
          manix
        ];

        shellHook = ''
          echo "d-wsl development environment"
          echo ""
          echo "Useful commands:"
          echo "  nix flake check"
          echo "  nix fmt"
          echo "  statix check ."
          echo "  deadnix ."
        '';
      };
    };
}
