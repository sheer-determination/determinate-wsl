{ den, ... }:
{
  den.aspects.dnix-wsl = {
    includes = [
      den.aspects.determinate-nix
      den.aspects.codex-overlay
      den.aspects.base-system-packages
      den.aspects.wsl-platform
    ];

    nixos =
      { ... }:
      {
        home-manager.useGlobalPkgs = true;
        home-manager.useUserPackages = true;

        fileSystems."/".device = "/dev/disk/by-label/nixos";
      };
  };
}
