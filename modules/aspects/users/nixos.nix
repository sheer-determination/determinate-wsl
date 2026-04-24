{ den, ... }:
{
  den.aspects.user-nixos = {
    includes = [
      den.provides.primary-user
      (den.provides.user-shell "zsh")
      den.aspects.shell
      den.aspects.dev-tools
      den.aspects.vscode-nix-ld
      den.aspects.ssh
    ];
  };
}
