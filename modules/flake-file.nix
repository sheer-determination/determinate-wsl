{
  inputs,
  ...
}:
{
  imports = [
    (inputs.flake-file.flakeModules.dendritic or { })
    (inputs.den.flakeModules.dendritic or { })
  ];

  systems = [ "x86_64-linux" ];

  flake-file = {
    description = "A Den-based WSL NixOS flake";

    inputs = {
      nixpkgs.url = "https://flakehub.com/f/NixOS/nixpkgs/0";
      nixpkgs-lib.follows = "nixpkgs";

      den.url = "github:vic/den";
      flake-file.url = "github:vic/flake-file";
      import-tree.url = "github:vic/import-tree";

      flake-parts = {
        url = "github:hercules-ci/flake-parts";
        inputs.nixpkgs-lib.follows = "nixpkgs-lib";
      };

      determinate.url = "https://flakehub.com/f/DeterminateSystems/determinate/*";

      nixos-wsl = {
        url = "github:nix-community/NixOS-WSL";
        inputs.nixpkgs.follows = "nixpkgs";
      };

      home-manager = {
        url = "https://flakehub.com/f/nix-community/home-manager/0";
        inputs.nixpkgs.follows = "nixpkgs";
      };

      nix-ld = {
        url = "github:Mic92/nix-ld";
        inputs.nixpkgs.follows = "nixpkgs";
      };

      agenix = {
        url = "https://flakehub.com/f/ryantm/agenix/0";
        inputs.nixpkgs.follows = "nixpkgs";
      };

      codex-cli-nix = {
        url = "github:sadjow/codex-cli-nix";
        inputs.nixpkgs.follows = "nixpkgs";
      };
    };
  };
}
