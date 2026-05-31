{ den, ... }:
{
  den.aspects.user-nixos = {
    includes = [
      den.batteries.primary-user
      (den.batteries.user-shell "zsh")
      den.aspects.shell
      den.aspects.dev-tools
      den.aspects.vscode-nix-ld
      den.aspects.ssh
    ];
  };
}
