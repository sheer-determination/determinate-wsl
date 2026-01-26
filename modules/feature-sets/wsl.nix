# Curated feature set for a WSL host

{ self, inputs, ... }:
{
  flake.featureSets.wsl = [
    # External modules
    inputs.determinate.nixosModules.default
    inputs.nixos-wsl.nixosModules.default
    inputs.nix-ld.nixosModules.nix-ld
    inputs.home-manager.nixosModules.home-manager
    inputs.agenix.nixosModules.default

    # Local feature modules
    self.modules.nixos.system
    self.modules.nixos.wsl
    self.modules.nixos.nixDev
    self.modules.nixos.nixLd
    self.modules.nixos.homeManager
    self.modules.nixos.ssh
    self.modules.nixos.agenix
  ];
}
