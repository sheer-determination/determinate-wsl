{
  den.aspects."nixpkgs-substitute-all-compat".nixos =
    { pkgs, ... }:
    let
      substituteAllCompat =
        attrs:
        let
          replacements = builtins.removeAttrs attrs [
            "src"
            "text"
            "name"
          ];
          needles = builtins.map (name: "@${name}@") (builtins.attrNames replacements);
          coerce =
            value:
            if pkgs.lib.isDerivation value then
              value.outPath
            else if value ? outPath then
              builtins.toString value.outPath
            else
              builtins.toString value;
          values = builtins.map coerce (builtins.attrValues replacements);
          haystack =
            if attrs ? src then
              builtins.readFile attrs.src
            else if attrs ? text then
              attrs.text
            else
              throw "lib.substituteAll expects `src` or `text`.";
          result = builtins.replaceStrings needles values haystack;
          name = if attrs ? name then attrs.name else "substituteAll";
        in
        pkgs.writeText name result;
    in
    {
      _module.args.lib =
        let
          compat = substituteAllCompat;
        in
        pkgs.lib
        // {
          substituteAll = compat;
          strings = (pkgs.lib.strings or { }) // {
            substituteAll = compat;
          };
        };

      nixpkgs.overlays = [
        (
          final: prev:
          let
            compat = substituteAllCompat;
          in
          {
            lib = prev.lib // {
              substituteAll = compat;
              strings = (prev.lib.strings or { }) // {
                substituteAll = compat;
              };
            };
            substituteAll = compat;
          }
        )
      ];
    };
}
