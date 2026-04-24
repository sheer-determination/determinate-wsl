# d-wsl flake

This is a single-host Den flake for NixOS on WSL. The flake stays as a thin
`flake-parts` wrapper over `import-tree`; host behavior is composed from Den
aspects under `modules/aspects/`.

```text
flake.nix
modules/
  den.nix                       # Den flake integration
  defaults.nix                  # shared state versions and global defaults
  hosts.nix                     # host declarations
  devshell.nix                  # formatter and dev shell
  nh.nix                        # nh build packages
  aspects/
    d-wsl.nix                   # main host aspect
    nixos.nix                   # main user aspect for user `nixos`
    system-base.nix             # base NixOS packages and services
    determinate-nix.nix         # Determinate Nix integration
    home-shell.nix
    nixpkgs-substitute-all-compat.nix
    nix-ld-vscode.nix
    nix-tooling.nix
    ssh-bootstrap.nix
```

## Public Interface

- Host output: `nixosConfigurations.d-wsl`
- Host declaration: `den.hosts.x86_64-linux."d-wsl"`
- User declaration: `den.hosts.x86_64-linux."d-wsl".users.nixos`
- Main aspects:
  - `den.aspects."d-wsl"`
  - `den.aspects.nixos`

## How It Wires Together

- `flake.nix` calls `mkFlake` on `inputs.import-tree ./modules`
- `modules/den.nix` imports `inputs.den.flakeModule`
- `modules/defaults.nix` sets shared state versions and global defaults
- `modules/hosts.nix` declares the WSL host and its `nixos` user
- `modules/aspects/d-wsl.nix` composes the host concerns and local WSL extras
- `modules/aspects/nixos.nix` composes the user concerns

Den's WSL context provider is activated by `host.wsl.enable = true` in
`modules/hosts.nix`. The locked Den version still requires `inputs.nixos-wsl`
for the default WSL module, so that input remains. Local WSL-specific extras are
limited to `pkgs.wslu` and `wsl.wslConf.network.hostname`.

## Determinate Nix

This flake uses Determinate on NixOS through its NixOS module, isolated in
`modules/aspects/determinate-nix.nix`. The `determinate` input intentionally
does not use `inputs.nixpkgs.follows`; Determinate recommends keeping its own
pinned `nixpkgs` input to avoid cache misses.

For the first switch onto Determinate Nix, use the extra cache settings:

```bash
sudo nixos-rebuild switch --flake .#d-wsl \
  --option extra-substituters https://install.determinate.systems \
  --option extra-trusted-public-keys cache.flakehub.com-3:hJuILl5sVK4iKm86JzgdXW12Y2Hwd5G07qKtHTOcDCM=
```

Once the machine is running Determinate Nix, normal rebuilds should be enough:

```bash
nh os switch . -H d-wsl
```

## Codex CLI

Codex CLI is provided by the `codex-cli-nix` input and cached through
`https://codex-cli.cachix.org`. The NixOS configuration installs the Cachix
substituter and trusted public key, while Home Manager and the dev shell install
the flake package directly.

## Den Batteries In Use

- `define-user` creates the NixOS and Home Manager user records
- `hostname` sets `networking.hostName` from the host declaration
- WSL context support imports the NixOS-WSL module when `host.wsl.enable = true`
- `primary-user` marks `nixos` as the primary user and sets WSL `defaultUser`
- `user-shell` configures `zsh` across NixOS and Home Manager
- `unfree [ "claude-code" "unrar" ]` enables only the known unfree packages

## Extending The Flake

Add a new host:

1. Add it to `modules/hosts.nix`
2. Give it a uniquely named host aspect file under `modules/aspects/`
3. Reuse helper aspects like `system-base` or add new uniquely named ones

Add a new reusable concern:

1. Create a uniquely named file under `modules/aspects/`
2. Export it as `den.aspects.<name>`
3. Include it from the relevant host or user aspect
