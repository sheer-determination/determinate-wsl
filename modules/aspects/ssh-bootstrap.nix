{
  den.aspects.ssh-bootstrap =
    {
      host,
      user,
      pkgs,
      ...
    }:
    {
      nixos.programs.ssh.startAgent = true;

      homeManager.programs.ssh = {
        enable = true;
        enableDefaultConfig = false;
        matchBlocks."*" = {
          identityFile = "~/.ssh/id_ed25519";
          serverAliveInterval = 60;
          serverAliveCountMax = 3;
          compression = false;
          hashKnownHosts = false;
        };
      };

      homeManager.systemd.user.services.generate-ssh-key = {
        Unit = {
          Description = "Generate SSH key for ${user.userName}";
          ConditionPathExists = "!%h/.ssh/id_ed25519";
        };

        Service = {
          Type = "oneshot";
          ExecStart = pkgs.writeShellScript "generate-ssh-key" ''
            mkdir -p "$HOME/.ssh"
            chmod 700 "$HOME/.ssh"
            exec ${pkgs.openssh}/bin/ssh-keygen -t ed25519 -f "$HOME/.ssh/id_ed25519" -N "" -C "${user.userName}@${host.hostName}"
          '';
        };

        Install.WantedBy = [ "default.target" ];
      };
    };
}
