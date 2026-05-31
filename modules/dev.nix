{ den, inputs, ... }:
{
  den.schema.flake-system.includes = [ den.aspects.dev-shell ];

  den.aspects.dev-shell.devShells =
    { pkgs, ... }:
    {
      default = pkgs.mkShell {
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
          ++ [ inputs.codex-cli-nix.packages.${pkgs.system}.default ];
      };
    };
}
