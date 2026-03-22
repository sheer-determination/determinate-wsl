{
  den.aspects.wsl-platform =
    { host, ... }:
    {
      wsl.enable = true;
      wsl.wslConf.network.hostname = host.hostName;

      nixos =
        { pkgs, ... }:
        {
          environment.systemPackages = [ pkgs.wslu ];
        };
    };
}
