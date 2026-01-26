# System feature: core packages and users

{ ... }:
{
  flake.modules.nixos.system =
    {
      pkgs,
      vars,
      agenix,
      ...
    }:
    {
      # Nixpkgs configuration
      nixpkgs.config.allowUnfree = true;

      # System packages
      environment.systemPackages =
        with pkgs;
        [
          # Development tools
          claude-code
          git
          direnv

          # Editors
          vim
          neovim
          micro

          # CLI utilities
          tmux
          bottom
          curl
          wget
          rsync
          restic
          tree

          # Archive tools
          unrar
          p7zip

          # Security
          openssl

          # System info
          microfetch
        ]
        ++ [ agenix ];

      # Programs configuration
      programs.zsh.enable = true;

      # User configuration
      users.users.${vars.username} = {
        isNormalUser = true;
        shell = pkgs.zsh;
        extraGroups = [ "wheel" ];
      };
    };
}
