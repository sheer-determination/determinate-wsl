# Home-manager integration feature
# Configures home-manager for the system user

{ self, ... }:
{
  flake.modules.nixos.homeManager =
    { vars, agenix, ... }:
    {
      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        users.${vars.username} = {
          imports = [
            self.modules.homeManager.base
            self.modules.homeManager.nixDev
            self.modules.homeManager.ssh
          ];
        };
        extraSpecialArgs = {
          inherit vars agenix;
        };
      };
    };
}
