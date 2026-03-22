{ den, ... }:
{
  den.aspects.nixos = {
    includes = [
      den.provides.primary-user
      (den.provides.user-shell "zsh")
      den.aspects.home-shell
      den.aspects.nix-tooling
      den.aspects.nix-ld-vscode
      den.aspects.ssh-bootstrap
    ];
  };
}
