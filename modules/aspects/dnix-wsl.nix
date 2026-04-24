{ den, inputs, ... }:
{
  den.aspects.dnix-wsl = {
    includes = [
      den.aspects.determinate-nix
      den.aspects."nixpkgs-substitute-all-compat"
      den.aspects.base-system-packages
      den.aspects.wsl-platform
    ];

    nixos =
      { ... }:
      {
        home-manager.useGlobalPkgs = true;
        home-manager.useUserPackages = true;
        home-manager.extraSpecialArgs = { inherit inputs; };

        fileSystems."/".device = "/dev/disk/by-label/nixos";
      };
  };
}
