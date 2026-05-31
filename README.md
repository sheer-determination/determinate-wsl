# d-wsl flake

This is a single-host Den flake for NixOS on WSL. `flake.nix` is hand-written
and evaluates Den directly with `inputs.den.flakeModule` plus `import-tree`; host
behavior is composed from Den aspects under `modules/aspects/`.

```text
flake.nix
modules/
  den.nix                       # Den output settings
  defaults.nix                  # shared state versions and global defaults
  host.nix                      # host and user declarations
  dev.nix                       # Den devShell output
  rebuild.nix                   # Den nh rebuild packages output
  aspects/
    hosts/d-wsl.nix             # host-d-wsl composition
    users/nixos.nix             # user-nixos composition
    system/base.nix             # nixos-base packages and services
    system/determinate.nix      # Determinate Nix integration
    system/nixpkgs-compat.nix   # temporary Nixpkgs compatibility shim
    home/shell.nix              # shell and prompt
    home/dev-tools.nix          # editor, direnv, and Nix tooling
    home/ssh.nix                # SSH client and key bootstrap
    integrations/vscode-nix-ld.nix
```

## Public Interface

- Host output: `nixosConfigurations.d-wsl`
- Package output: `packages.x86_64-linux.d-wsl`
- Dev shell output: `devShells.x86_64-linux.default`
- Evaluated NixOS release: `26.05`
- Den input: `path:/home/nixos/projects/den`
- Host declaration: `den.hosts.x86_64-linux."d-wsl"`
- User declaration: `den.hosts.x86_64-linux."d-wsl".users.nixos`
- Host aspect: `den.aspects.host-d-wsl`
- User aspect: `den.aspects.user-nixos`

## Release Inputs

The evaluated system release is NixOS `26.05`. The compatibility
`system.stateVersion` and Home Manager `home.stateVersion` remain pinned in
`modules/defaults.nix` so persistent state migrations stay explicit.

This workspace uses the local Den checkout at `/home/nixos/projects/den`
through `den.url = "path:/home/nixos/projects/den"`.

## How It Wires Together

- `flake.nix` evaluates Den directly and exports `denConfig.config.flake`
- `modules/den.nix` sets `den.systems` for the WSL target
- `modules/defaults.nix` sets shared state versions and global defaults
- `modules/host.nix` declares the WSL host, user, and their explicit aspects
- `modules/dev.nix` contributes the dev shell through Den `devShells`
- `modules/rebuild.nix` contributes nh rebuild packages through Den `packages`
- `modules/aspects/hosts/d-wsl.nix` composes the host concerns and local WSL extras
- `modules/aspects/users/nixos.nix` composes the user concerns

Den WSL context support is activated by `host.wsl.enable = true` in
`modules/host.nix`. The locked Den version still requires `inputs.nixos-wsl`
for the default WSL module, so that input remains. Local WSL-specific extras are
limited to `wsl.wslConf.network.hostname` and the `/usr/bin/bash` compatibility
link used by external WSL launchers.

## Determinate Nix

This flake uses Determinate on NixOS through its NixOS module, isolated in
`modules/aspects/system/determinate.nix`. The `determinate` input intentionally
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
the flake package directly. The WSL host activation also creates `/usr/bin/bash`
for the Codex app and other launchers that hard-code that FHS path.

## Den Batteries In Use

- `define-user` creates the NixOS and Home Manager user records
- `hostname` sets `networking.hostName` from the host declaration
- WSL context support imports the NixOS-WSL module when `host.wsl.enable = true`
- `primary-user` marks `nixos` as the primary user and sets WSL `defaultUser`
- `user-shell` configures `zsh` across NixOS and Home Manager
- `unfree [ "claude-code" "unrar" ]` enables only the known unfree packages

## Extending The Flake

Add a new host:

1. Add it to `modules/host.nix`
2. Give it a host aspect file under `modules/aspects/hosts/`
3. Reuse helper aspects like `nixos-base`, or add new ones in the relevant aspect folder

Add a new reusable concern:

1. Create a file under the closest folder in `modules/aspects/`
2. Export it as a role-based aspect, for example `den.aspects.dev-tools`
3. Include it from the relevant host or user aspect
