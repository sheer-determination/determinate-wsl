{ den, ... }:
{
  den.hosts.x86_64-linux."d-wsl" = {
    aspect = den.aspects.host-d-wsl;

    wsl.enable = true;

    users.nixos = {
      aspect = den.aspects.user-nixos;
      classes = [ "homeManager" ];
    };
  };
}
