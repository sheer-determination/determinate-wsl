{
  den.aspects.vscode-nix-ld =
    { pkgs, ... }:
    let
      serverEnvSetup = ''
        export NIX_LD="${pkgs.stdenv.cc.bintools.dynamicLinker}"
        export NIX_LD_LIBRARY_PATH="${
          pkgs.lib.makeLibraryPath [
            pkgs.stdenv.cc.cc
            pkgs.zlib
            pkgs.openssl
            pkgs.curl
            pkgs.icu
            pkgs.gcc-unwrapped
          ]
        }"
      '';
    in
    {
      nixos.programs.nix-ld.dev.enable = true;

      homeManager.home.file = {
        ".vscode-server/server-env-setup".text = serverEnvSetup;
        ".vscodium-server/server-env-setup".text = serverEnvSetup;
      };
    };
}
