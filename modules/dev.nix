{
  perSystem =
    {
      inputs',
      pkgs,
      ...
    }:
    {
      formatter = pkgs.nixfmt-tree;

      devShells.default = pkgs.mkShell {
        packages =
          with pkgs;
          [
            nixfmt
            alejandra
            git
            ripgrep
            statix
            deadnix
            nil
            manix
          ]
          ++ [ inputs'.codex-cli-nix.packages.default ];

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
