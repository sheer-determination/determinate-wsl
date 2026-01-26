{ self, baseVars, ... }:
let
  hostname = "dnix-wsl";
in
{
  inherit hostname;
  system = "x86_64-linux";
  vars = baseVars // { inherit hostname; };
  modules = self.featureSets.wsl ++ [
    self.modules.nixos.hardware
    { system.stateVersion = baseVars.stateVersion; }
  ];
}
