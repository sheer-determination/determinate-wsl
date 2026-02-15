# Curated feature set for a WSL host

{ inputs, ... }:
{
  flake.featureSets.wsl = [
    # External modules
    inputs.determinate.nixosModules.default
    inputs.nixos-wsl.nixosModules.default
    inputs.nix-ld.nixosModules.nix-ld
    inputs.home-manager.nixosModules.home-manager
    inputs.agenix.nixosModules.default

    # Local feature modules
    inputs.self.modules.nixos.system
    inputs.self.modules.nixos.wsl
    inputs.self.modules.nixos.nixDev
    inputs.self.modules.nixos.nixLd
    inputs.self.modules.nixos.homeManager
    inputs.self.modules.nixos.ssh
    inputs.self.modules.nixos.agenix
  ];
}
