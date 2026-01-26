{ self, baseVars, ... }:
{
  "dnix-wsl" = import ./dnix-wsl { inherit self baseVars; };
}
