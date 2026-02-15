# determinate-wsl flake

This flake is structured using a dendritic flake-parts layout. The topology is:

```
flake.nix
modules/
  nix/flake-parts/        # Flake-parts wiring, systems, helper lib, devshell
  vars/                   # Shared variables exported as flake output
  hosts/                  # Host modules + nixosConfigurations wiring
  features/               # Feature modules (core + infra)
  feature-sets/           # Curated bundles of features
vars/default.nix          # Shared defaults consumed by modules/vars/flake-parts.nix
```

## Feature sets

Feature sets are curated lists of modules that define a complete profile. The current set is:

- `modules/feature-sets/wsl.nix`
  - External modules: determinate, NixOS-WSL, nix-ld, home-manager, agenix
  - Local features: system, wsl, nix-dev, nix-ld, home-manager, ssh, agenix

Hosts can compose a feature set and add/override modules as needed.

## Hosts

Hosts now live under `modules/hosts/`:

- `modules/hosts/<name>/flake-parts.nix` declares `flake.nixosConfigurations`
- `modules/hosts/<name>/nixos.nix` declares `flake.modules.nixos.<name>`

Example host: `modules/hosts/dnix-wsl/`.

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
- optional `default.nix` for local composition helpers

## Hardware configuration

The hardware file is kept unchanged but moved to:

`modules/features/core/hardware/hardware-configuration.nix`

The wrapper module at `modules/features/core/hardware/nixos.nix` imports it.

## How it wires together

- `flake.nix` recursively loads dendritic entry files in `modules/` (`flake-parts.nix`, `nixos.nix`, `home.nix`).
- `modules/nix/flake-parts/lib.nix` provides `self.lib.mkNixos`.
- `modules/hosts/dnix-wsl/flake-parts.nix` uses that helper to publish `nixosConfigurations`.
- `modules/hosts/dnix-wsl/nixos.nix` composes `self.featureSets.wsl` plus host overrides.

## Extending the flake

Add a new host:

1. Create `modules/hosts/<name>/flake-parts.nix`
2. Create `modules/hosts/<name>/nixos.nix`
3. Reuse `self.featureSets.wsl` or define a new set in `modules/feature-sets/`

Add a new feature:

1. Create a folder under `modules/features/core` or `modules/features/infra`
2. Add `nixos.nix` / `home.nix` as needed, plus `default.nix`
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
