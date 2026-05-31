{
  den,
  lib,
  ...
}:
{
  den.schema.user.classes = lib.mkDefault [ "homeManager" ];

  den.default = {
    nixos.system.stateVersion = "25.05";
    homeManager.home.stateVersion = "25.05";
  };

  den.default.includes = [
    den.batteries.define-user
    den.batteries.hostname
  ];
}
