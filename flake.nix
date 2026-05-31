{
  description = "A Den-based WSL NixOS flake";

  outputs =
    inputs:
    let
      denConfig = inputs.nixpkgs.lib.evalModules {
        modules = [
          inputs.den.flakeModule
          inputs.den.flakeOutputs.packages
          inputs.den.flakeOutputs.devShells
          (inputs.import-tree ./modules)
        ];
        specialArgs = { inherit inputs; };
      };
    in
    denConfig.config.flake
    // {
      formatter.x86_64-linux = inputs.nixpkgs.legacyPackages.x86_64-linux.nixfmt-tree;
    };

  inputs = {
    agenix = {
      url = "https://flakehub.com/f/ryantm/agenix/0";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    codex-cli-nix = {
      url = "github:sadjow/codex-cli-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    den.url = "path:/home/nixos/projects/den";

    determinate.url = "https://flakehub.com/f/DeterminateSystems/determinate/*";

    home-manager = {
      url = "https://flakehub.com/f/nix-community/home-manager/0";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    import-tree.url = "github:vic/import-tree";

    nix-ld = {
      url = "github:Mic92/nix-ld";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixpkgs.url = "https://flakehub.com/f/NixOS/nixpkgs/0";
  };
}
