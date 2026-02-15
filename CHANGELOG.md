# Changelog

All notable changes to this repository since the start of the `beta` branch are documented here.

## [2.1.0] - 2026-02-15

### Breaking
- Consolidated host and shared user/system topology into `modules/configuration/` (`settings.nix`, `hosts.nix`, `hosts/*.nix`), replacing the previous split across `hosts/`, `vars/`, and `parts/`.
- Consolidated flake-parts wiring into `modules/flake-parts/` and removed the prior `modules/nix/flake-parts/`, `modules/hosts/`, and `modules/vars/` layout.
- Removed all `default.nix` wrapper files; module wiring is now handled through recursive entry-file imports and file-based composition.

### Added
- `modules/flake-parts/feature-sets.nix` to auto-import feature-set modules from `modules/feature-sets/`.
- `modules/flake-parts/topology.nix` to build `nixosConfigurations` from `modules/configuration/hosts/`.
- `modules/configuration/hosts.nix` to auto-load all host definitions from `modules/configuration/hosts/`.

### Changed
- `README.md` updated to describe the consolidated structure and host extension workflow.
- Flake composition now favors recursive/module-directory imports over explicit wrapper modules.

### Removed
- Legacy structure and wrappers:
  - root `hosts/`, `config/`, `parts/`, `vars/`
  - `modules/default.nix`, `modules/features/**/default.nix`, and `modules/feature-sets/default.nix`
  - `modules/hosts/`, `modules/vars/`, and `modules/nix/flake-parts/`

## [2.0.0] - 2026-01-26

### Breaking
- Replaced the flat `modules/` layout with a dendritic layout under `modules/features/` (core + infra), including scope splits into `nixos.nix` and `home.nix` where applicable.
- Moved `hardware-configuration.nix` into `modules/features/core/hardware/` and now import it via a wrapper module.
- Removed legacy module entry points such as `modules/home.nix`, `modules/home-manager.nix`, `modules/nix-ld-config.nix`, and `modules/nix-dev/*` in favor of feature-scoped files.

### Added
- `hosts/` layer with per-host topology (example: `hosts/dnix-wsl/default.nix`).
- `vars/default.nix` for shared defaults (e.g., `username`, `stateVersion`).
- `modules/feature-sets/` with a curated `wsl` feature set that aggregates external modules plus local features.
- Core/infra feature grouping under `modules/features/core` and `modules/features/infra`.

### Changed
- `parts/nixos.nix` now performs host wiring only (maps `hosts/` into `nixosConfigurations`).
- `flake.nix` imports the feature tree and feature sets, aligning with the new dendritic pattern.
- `README.md` rewritten to describe the new architecture and composition model.
- `secrets/README.md` updated to reference the new feature paths.
