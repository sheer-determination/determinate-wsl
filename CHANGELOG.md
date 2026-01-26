# Changelog

All notable changes to this repository since the start of the `beta` branch are documented here.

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

