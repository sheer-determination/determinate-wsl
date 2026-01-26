# WSL feature configuration

{ ... }:
{
  flake.modules.nixos.wsl =
    { pkgs, vars, ... }:
    {
      # WSL configuration
      wsl = {
        enable = true;
        defaultUser = vars.username;
        wslConf.network.hostname = vars.hostname;
      };

      # WSL utilities
      environment.systemPackages = [ pkgs.wslu ];
    };
}
