{ inputs, ... }:
{
  den.hosts.x86_64-linux."d-wsl" = {
    instantiate =
      args:
      inputs.nixpkgs.lib.nixosSystem (
        args
        // {
          specialArgs = (args.specialArgs or { }) // {
            inherit inputs;
          };
        }
      );

    wsl.enable = true;

    users.nixos = {
      classes = [ "homeManager" ];
    };
  };
}
