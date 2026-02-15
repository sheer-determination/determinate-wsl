{
  description = "An NixOS flake template that you can adapt to your own system";

  inputs = {
    nixpkgs.url = "https://flakehub.com/f/NixOS/nixpkgs/0";

    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };

    determinate = {
      url = "https://flakehub.com/f/DeterminateSystems/determinate/3";
      inputs.nixpkgs.follows = "nixpkgs";
    };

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
  };

  outputs =
    inputs:
    let
      flakePartsRoot = ./modules/flake-parts/flake-parts.nix;
      dendriticEntryFiles = [
        "flake-parts.nix"
        "nixos.nix"
        "home.nix"
      ];

      collectFlakeModules =
        dir:
        let
          entries = builtins.readDir dir;
          names = builtins.attrNames entries;
          collectOne =
            name:
            let
              kind = entries.${name};
              path = dir + "/${name}";
            in
            if kind == "directory" then
              collectFlakeModules path
            else if kind == "regular" && builtins.elem name dendriticEntryFiles then
              [ path ]
            else
              [ ];
        in
        builtins.concatLists (map collectOne names);

      recursiveImports = collectFlakeModules ./modules;
      extraImports = builtins.filter (path: path != flakePartsRoot) recursiveImports;
    in
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      # Keep flake-parts wiring anchored explicitly, then layer recursive modules.
      imports = [ flakePartsRoot ] ++ extraImports;
      # Defensive fallback: avoid missing `systems` if flake-parts module wiring regresses.
      systems = [ "x86_64-linux" ];
    };
}
