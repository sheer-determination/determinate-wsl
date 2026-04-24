{ den, inputs, ... }:
{
  den.aspects."d-wsl" =
    { host, ... }:
    {
      includes = [
        den.aspects.determinate-nix
        den.aspects."nixpkgs-substitute-all-compat"
        den.aspects.system-base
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
          home-manager.extraSpecialArgs = { inherit inputs; };

          fileSystems."/".device = "/dev/disk/by-label/nixos";

          environment.systemPackages = [ pkgs.wslu ];
        };
    };
}
