{ inputs, settings, ... }:
let
  hostname = "dnix-wsl";
in
{
  inherit hostname;
  system = "x86_64-linux";
  vars = settings // { inherit hostname; };
  modules = inputs.self.featureSets.wsl ++ [
    inputs.self.modules.nixos.hardware
    { system.stateVersion = settings.stateVersion; }
  ];
}
