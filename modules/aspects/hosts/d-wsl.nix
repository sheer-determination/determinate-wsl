{ den, ... }:
{
  den.aspects.host-d-wsl =
    { host, ... }:
    {
      includes = [
        den.aspects.nixpkgs-compat
        den.aspects.determinate
        den.aspects.nixos-base
        (den.batteries.unfree [
          "claude-code"
          "unrar"
        ])
      ];

      wsl.wslConf.network.hostname = host.hostName;

      nixos =
        { pkgs, ... }:
        {
          # NixOS 26.05 defaults to dbus-broker. In an already-running WSL
          # session, switching from dbus-daemon can leave the old process under
          # the broker unit, causing activation reloads to time out.
          services.dbus.implementation = "dbus";

          # External WSL launchers such as the Codex app may call this FHS path
          # directly even though NixOS normally exposes bash under /bin.
          system.activationScripts.usrbinbash = ''
            mkdir -p /usr/bin
            chmod 0755 /usr/bin
            ln -sfn ${pkgs.bashInteractive}/bin/bash /usr/bin/.bash.tmp
            mv /usr/bin/.bash.tmp /usr/bin/bash
          '';

          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
        };
    };
}
