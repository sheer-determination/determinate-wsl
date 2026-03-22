{
  den.aspects.base-system-packages.nixos =
    {
      pkgs,
      inputs,
      ...
    }:
    {
      imports = [
        inputs.nix-ld.nixosModules.nix-ld
        inputs.agenix.nixosModules.default
      ];

      nixpkgs.config.allowUnfree = true;

      environment.systemPackages =
        with pkgs;
        [
          claude-code
          codex
          git
          direnv
          lazygit
          vim
          neovim
          micro
          tmux
          bottom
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
