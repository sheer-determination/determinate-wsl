# Home-manager integration feature
# Configures home-manager for the system user

{ inputs, ... }:
{
  flake.modules.nixos.homeManager =
    { vars, inputs, ... }:
    {
      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        users.${vars.username} = {
          imports = [
            inputs.self.modules.homeManager.base
            inputs.self.modules.homeManager.nixDev
            inputs.self.modules.homeManager.ssh
          ];
        };
        extraSpecialArgs = { inherit vars inputs; };
      };
    };
}
