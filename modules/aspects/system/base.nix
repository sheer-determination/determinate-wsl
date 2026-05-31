{ inputs, ... }:
{
  den.aspects.nixos-base.nixos =
    { pkgs, ... }:
    {
      imports = [
        inputs.nix-ld.nixosModules.nix-ld
        inputs.agenix.nixosModules.default
      ];

      nix.settings = {
        substituters = [ "https://codex-cli.cachix.org" ];
        trusted-public-keys = [
          "codex-cli.cachix.org-1:1Br3H1hHoRYG22n//cGKJOk3cQXgYobUel6O8DgSing="
        ];
      };

      environment.systemPackages =
        with pkgs;
        [
          claude-code
          nh
          git
          direnv
          lazygit
          vim
          neovim
          micro
          tmux
          bottom
          bubblewrap
          curl
          wget
          rsync
          restic
          tree
          unrar
          p7zip
          openssl
          microfetch
        ]
        ++ [ (pkgs.callPackage "${inputs.agenix}/pkgs/agenix.nix" { ageBin = pkgs.age; }) ];
    };
}
