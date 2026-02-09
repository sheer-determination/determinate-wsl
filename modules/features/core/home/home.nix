# Home-manager base feature

{ ... }:
{
  flake.modules.homeManager.base =
    {
      pkgs,
      vars,
      inputs,
      ...
    }:
    {
      home = {
        username = vars.username;
        homeDirectory = "/home/${vars.username}";
        stateVersion = vars.stateVersion;

        # User packages
        packages =
          with pkgs;
          [
            eza
            microfetch
            codex
            claude-code
          ]
          ++ [ (pkgs.callPackage "${inputs.agenix}/pkgs/agenix.nix" { ageBin = pkgs.age; }) ];
      };

      fonts = {
        # Disable GUI font management; terminal-only environment.
        fontconfig.enable = false;
      };

      programs = {
        # Allow home-manager to manage itself
        home-manager.enable = true;

        # Shell prompt
        oh-my-posh = {
          enable = true;
          enableBashIntegration = true;
          enableZshIntegration = true;
          useTheme = "night-owl";
        };

        # Shells
        bash.enable = true;
        bash.enableCompletion = true;

        zsh = {
          enable = true;
          enableCompletion = true;
          autosuggestion.enable = true;
          syntaxHighlighting.enable = true;
        };

        # CLI tools with shell integration
        fzf.enable = true;
        fzf.enableBashIntegration = true;
        fzf.enableZshIntegration = true;

        zoxide.enable = true;
        zoxide.enableBashIntegration = true;
        zoxide.enableZshIntegration = true;

        bat.enable = true;
        bat.config.theme = "TwoDark";

        # Note: direnv, micro, and shell aliases now provided by nix-dev feature
      };
    };
}
