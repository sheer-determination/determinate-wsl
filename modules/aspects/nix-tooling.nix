{ ... }:
let
  aliases = {
    nix-lint = "statix check . && deadnix .";
    nix-lint-verbose = "statix check . && deadnix --verbose .";
    nix-clean = "statix fix . && deadnix --edit . && nix fmt";
    nix-check = "nix flake check |& nom";
    nix-update = "nix flake update |& nom";
    nom-build = "nh os build . -H dnix-wsl";
    nom-switch = "nh os switch . -H dnix-wsl";
    nom-test = "nh os test . -H dnix-wsl";
    nix-deps = "nix-tree /run/current-system";
    nix-fmt = "nix fmt";
    nix-doc = "manix";
    nix-dead = "deadnix --hidden .";
  };
in
{
  den.aspects.nix-tooling = {
    nixos =
      { pkgs, ... }:
      {
        environment.systemPackages = with pkgs; [
          nil
          nixd
          nixfmt
          nixfmt-tree
          alejandra
          statix
          deadnix
          nix-tree
          nix-output-monitor
          manix
          fh
        ];
      };

    homeManager =
      { pkgs, ... }:
      let
        microLspPlugin = pkgs.fetchFromGitHub {
          owner = "AndCake";
          repo = "micro-plugin-lsp";
          rev = "v0.6.3";
          sha256 = "sha256-rZ9Vw9WPGNaJBGHKU40F6cBIYQ1JFtSKPDrheazKkPY=";
        };
      in
      {
        programs.direnv = {
          enable = true;
          enableBashIntegration = true;
          enableZshIntegration = true;
          nix-direnv.enable = true;
        };

        programs.micro = {
          enable = true;
          settings = {
            autosu = true;
            colorscheme = "monokai";
            mkparents = true;
            savecursor = true;
            saveundo = true;
            scrollbar = true;
            tabsize = 2;
            tabstospaces = true;
            clipboard = "external";
            clipboardcmd = "wslclip";
            lsp = true;
            lsp-autocomplete = true;
            lsp-signature-help = true;
            lsp-hover = true;
            lsp-diagnostics = true;
          };
        };

        programs.zsh.shellAliases = aliases;
        programs.bash.shellAliases = aliases;

        xdg.configFile."micro/plug/lsp" = {
          source = microLspPlugin;
          recursive = true;
          force = true;
        };

        xdg.configFile."micro/lsp-config.json" = {
          text = builtins.toJSON {
            "*.nix" = {
              command = "nil";
              args = [ ];
            };
          };
          force = true;
        };

        xdg.configFile."micro/bindings.json" = {
          text = builtins.toJSON {
            "Alt-/" = "lua:comment.comment";
            "CtrlUnderscore" = "lua:comment.comment";
            "Alt-k" = "command:lsp-hover";
            "Alt-d" = "command:lsp-definition";
            "Alt-r" = "command:lsp-references";
            "Alt-f" = "command:lsp-format";
            "Alt-a" = "command:lsp-code-action";
            "Alt-n" = "command:lsp-next-diagnostic";
            "Alt-p" = "command:lsp-prev-diagnostic";
          };
          force = true;
        };
      };
  };
}
