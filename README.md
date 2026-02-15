# determinate-wsl flake

This flake uses a dendritic flake-parts layout with centralized wiring.

```
flake.nix
modules/
  flake-parts/            # All flake-parts wiring in one place
    flake-parts.nix       # Framework + systems + local flake-parts imports
    devshell.nix          # perSystem formatter/dev shell
    feature-sets.nix      # Imports all feature-set modules
    topology.nix          # Builds nixosConfigurations from configuration hosts
  configuration/          # Consolidated user + system topology data
    settings.nix          # Shared defaults (username, stateVersion)
    hosts.nix             # Auto-loads host definitions from configuration/hosts
    hosts/
      dnix-wsl.nix
  features/               # Feature modules (core + infra)
  feature-sets/           # Curated bundles of features
```

## Feature sets

Feature sets are curated lists of modules that define a complete profile. The current set is:

- `modules/feature-sets/wsl.nix`
  - External modules: determinate, NixOS-WSL, nix-ld, home-manager, agenix
  - Local features: system, wsl, nix-dev, nix-ld, home-manager, ssh, agenix

Hosts can compose a feature set and add/override modules as needed.

## Hosts

Hosts are now defined under `modules/configuration/hosts/`.

- Each host file returns `{ system, vars, modules, ... }`.
- `modules/configuration/hosts.nix` automatically imports all host files in that directory.
- `modules/flake-parts/topology.nix` maps those hosts into `flake.nixosConfigurations`.

Example host: `modules/configuration/hosts/dnix-wsl.nix`.

## Features

Features are grouped by scope:

### Core (`modules/features/core`)
- `system` (NixOS packages, users, base programs)
- `wsl` (WSL enablement + wslu)
- `nix-dev` (Nix tooling, LSP, shell aliases)
- `home` (home-manager base user config)
- `home-manager` (system integration for HM)
- `hardware` (imports `hardware-configuration.nix`)

### Infra (`modules/features/infra`)
- `agenix` (secrets scaffolding)
- `nix-ld` (nix-ld + VSCode server env)
- `ssh` (SSH agent + home SSH config)

Each feature is split by scope where applicable:

- `nixos.nix` for system-level configuration
- `home.nix` for home-manager configuration

Wrapper `default.nix` files were removed; imports are file-based and recursive.

## Hardware configuration

The hardware file is kept unchanged but moved to:

`modules/features/core/hardware/hardware-configuration.nix`

The wrapper module at `modules/features/core/hardware/nixos.nix` imports it.

## How it wires together

- `flake.nix` recursively loads dendritic entry files in `modules/` (`flake-parts.nix`, `nixos.nix`, `home.nix`).
- `modules/flake-parts/flake-parts.nix` is the single flake-parts entrypoint.
- `modules/flake-parts/feature-sets.nix` imports all feature-set modules from `modules/feature-sets/`.
- `modules/flake-parts/topology.nix` imports shared settings and hosts from `modules/configuration/` and generates `nixosConfigurations`.

## Extending the flake

Add a new host:

1. Create `modules/configuration/hosts/<name>.nix`
2. Return host fields (`system`, `vars`, `modules`)
3. Reuse `self.featureSets.wsl` or add a new set in `modules/feature-sets/`

Add a new feature:

1. Create a folder under `modules/features/core` or `modules/features/infra`
2. Add `nixos.nix` / `home.nix` as needed
3. Include it in a feature set

## Update Codex overlay

To update the pinned Codex release URL and sha256 in the overlay:

```bash
./scripts/update-codex-overlay.sh
```

Optional: pass a custom target file path:

```bash
./scripts/update-codex-overlay.sh modules/features/core/system/nixos.nix
```
