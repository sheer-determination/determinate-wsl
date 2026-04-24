# determinate-wsl flake

This flake now follows Den's current dendritic structure instead of the older
`featureSets` layout. The flake is a thin `flake-parts` wrapper over
`import-tree`, and the real configuration lives in a small set of top-level
modules plus uniquely named aspect files.

```
flake.nix
modules/
  dendritic.nix                 # Den flake integration
  defaults.nix                  # global defaults and Den batteries
  hosts.nix                     # host declarations
  devshell.nix                  # formatter + dev shell
  nh.nix                        # nh build packages
  aspects/
    determinate-nix.nix          # Determinate Nix integration
    dnix-wsl.nix                # main host aspect
    nixos-user.nix              # main user aspect for user `nixos`
    base-system-packages.nix
    home-shell.nix
    nixpkgs-substitute-all-compat.nix
    nix-ld-vscode.nix
    nix-tooling.nix
    ssh-bootstrap.nix
    wsl-platform.nix
```

## Public interface

- Host output: `nixosConfigurations.dnix-wsl`
- Host declaration: `den.hosts.x86_64-linux.dnix-wsl`
- User declaration: `den.hosts.x86_64-linux.dnix-wsl.users.nixos`
- Main aspects:
  - `den.aspects.dnix-wsl`
  - `den.aspects.nixos`

The previous `featureSets.wsl`, `self.modules.nixos.*`, and
`self.modules.homeManager.*` APIs were removed as part of the clean migration.

## How it wires together

- `flake.nix` calls `mkFlake` on `inputs.import-tree ./modules`
- `modules/dendritic.nix` imports Den's dendritic flake module
- `modules/defaults.nix` sets shared state versions and global batteries
- `modules/hosts.nix` declares the WSL host and its user
- `modules/aspects/*.nix` contain all behavior, with filenames chosen to be unique
- the single-host hardware stanza now lives directly inside `modules/aspects/dnix-wsl.nix`

## Determinate Nix

This flake uses Determinate on NixOS through its NixOS module, isolated in
`modules/aspects/determinate-nix.nix`. That is the appropriate integration path
for NixOS-WSL. The Determinate installer flow is for Linux and WSL systems that
are not running NixOS.

The `determinate` input intentionally does not use `inputs.nixpkgs.follows`.
Determinate recommends keeping its own pinned `nixpkgs` input to avoid cache
misses.

For the first switch onto Determinate Nix, use the extra cache settings:

```bash
sudo nixos-rebuild switch --flake .#dnix-wsl \
  --option extra-substituters https://install.determinate.systems \
  --option extra-trusted-public-keys cache.flakehub.com-3:hJuILl5sVK4iKm86JzgdXW12Y2Hwd5G07qKtHTOcDCM=
```

Once the machine is running Determinate Nix, normal rebuilds should be enough:

```bash
nh os switch . -H dnix-wsl
```

## Codex CLI

Codex CLI is provided by the `codex-cli-nix` input and cached through
`https://codex-cli.cachix.org`. The NixOS configuration installs the Cachix
substituter and trusted public key, while Home Manager and the dev shell install
the flake package directly.

## Den batteries in use

- `define-user` creates the NixOS and Home Manager user records
- `hostname` sets `networking.hostName` from the host declaration
- `wsl` imports the NixOS-WSL module when `host.wsl.enable = true`
- `primary-user` marks `nixos` as the primary user and sets WSL `defaultUser`
- `user-shell` configures `zsh` across NixOS and Home Manager

## Extending the flake

Add a new host:

1. Add it to `modules/hosts.nix`
2. Give it a uniquely named host aspect file under `modules/aspects/`
3. Reuse helper aspects like `base-system-packages` or add new uniquely named ones

Add a new reusable concern:

1. Create a uniquely named file under `modules/aspects/`
2. Export it as `den.aspects.<name>`
3. Include it from the relevant host or user aspect
