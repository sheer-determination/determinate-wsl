{ inputs, ... }:
{
  flake.modules.nixos.dnix-wsl = {
    imports = inputs.self.featureSets.wsl ++ [
      inputs.self.modules.nixos.hardware
    ];

    system.stateVersion = inputs.self.vars.stateVersion;
  };
}
