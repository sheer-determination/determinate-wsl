{ den, ... }:
{
  den.aspects.host-d-wsl =
    { host, ... }:
    {
      includes = [
        den.aspects.nixpkgs-compat
        den.aspects.determinate
        den.aspects.nixos-base
        (den.provides.unfree [
          "claude-code"
          "unrar"
        ])
      ];

      wsl.wslConf.network.hostname = host.hostName;

      nixos =
        { pkgs, ... }:
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;

          fileSystems."/".device = "/dev/disk/by-label/nixos";

          environment.systemPackages = [ pkgs.wslu ];
        };
    };
}
