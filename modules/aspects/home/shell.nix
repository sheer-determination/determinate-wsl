{
  den.aspects.shell.homeManager =
    {
      inputs',
      pkgs,
      ...
    }:
    let
      codex-cli = inputs'.codex-cli-nix.packages.default;
    in
    {
      home.packages =
        with pkgs;
        [
          eza
          microfetch
          ripgrep
          claude-code
        ]
        ++ [ codex-cli ];

      fonts.fontconfig.enable = false;

      programs = {
        home-manager.enable = true;

        oh-my-posh = {
          enable = true;
          enableBashIntegration = true;
          enableZshIntegration = true;
          useTheme = "night-owl";
        };

        bash = {
          enable = true;
          enableCompletion = true;
        };

        zsh = {
          enable = true;
          enableCompletion = true;
          autosuggestion.enable = true;
          syntaxHighlighting.enable = true;
        };

        fzf = {
          enable = true;
          enableBashIntegration = true;
          enableZshIntegration = true;
        };

        zoxide = {
          enable = true;
          enableBashIntegration = true;
          enableZshIntegration = true;
        };

        bat = {
          enable = true;
          config.theme = "TwoDark";
        };
      };
    };
}
