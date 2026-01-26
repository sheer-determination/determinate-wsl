# determinate-wsl flake

This flake is structured using a dendritic flake-parts layout. The topology is:

```
flake.nix
parts/nixos.nix           # Host wiring only
vars/default.nix          # Shared variables (username, stateVersion)
hosts/                    # Per-host topology
modules/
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

Hosts live under `hosts/` and provide:

- `system` (e.g., `x86_64-linux`)
- `vars` (merged from `vars/default.nix`)
- `modules` (feature set + extra host-specific modules)

Example host: `hosts/dnix-wsl/default.nix`.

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
- `default.nix` to compose the feature

## Hardware configuration

The hardware file is kept unchanged but moved to:

`modules/features/core/hardware/hardware-configuration.nix`

The wrapper module at `modules/features/core/hardware/nixos.nix` imports it.

## How it wires together

- `flake.nix` loads `parts/nixos.nix` and the feature/feature-set modules.
- `parts/nixos.nix` builds `nixosConfigurations` by mapping over `hosts/`.
- Each host picks a feature set and optionally adds overrides (e.g., hardware).

## Extending the flake

Add a new host:

1. Create `hosts/<name>/default.nix`
2. Add it to `hosts/default.nix`
3. Reuse `self.featureSets.wsl` or define a new set in `modules/feature-sets/`

Add a new feature:

1. Create a folder under `modules/features/core` or `modules/features/infra`
2. Add `nixos.nix` / `home.nix` as needed, plus `default.nix`
3. Include it in a feature set
