# Changelog

## [3.6.0] - 2026-05-31

### Changed
- Switched the evaluated NixOS system to `26.05` through refreshed inputs.
- Replaced generated `flake-file`/`flake-parts` wiring with a hand-written Den flake that imports `inputs.den.flakeModule` directly and exports Den-generated outputs.
- Pointed the Den input at the local checkout in `/home/nixos/projects/den` for active Den development.
- Moved dev shell and `nh` rebuild package outputs onto Den `devShells` and `packages` routes.
- Updated local Den references from `den.provides.*` to current `den.batteries.*` names.
- Replaced flake-parts `inputs'` package lookups with direct system-qualified flake input lookups.

### Added
- Added `bubblewrap` to the base NixOS package set so sandboxed tools can find `bwrap` after switching.
- Added the WSL `/usr/bin/bash` compatibility activation hook for external launchers that hard-code that path.

### Removed
- Removed root `flake-file`, `flake-parts`, and `nixpkgs-lib` inputs from the flake and lock file.
- Removed the generated `modules/flake-file.nix` module in favor of `modules/den.nix`.

### Notes
- Changes since the prior tagged release `v3.1.0` also include adopting `codex-cli-nix`, making `nh os` aliases target `d-wsl` explicitly, and reorganizing Den aspects into role-oriented `hosts`, `users`, `system`, `home`, and `integrations` directories.

## [3.5.0] - 2026-04-24

### Changed
- Renamed the public WSL host and host aspect from `dnix-wsl` to `d-wsl`.
- Renamed top-level module files to clearer single-purpose names: `flake-file.nix`, `host.nix`, `dev.nix`, and `rebuild.nix`.
- Reorganized local aspects under `hosts/`, `users/`, `system/`, `home/`, and `integrations/`.
- Renamed helper aspects by role, including `host-d-wsl`, `user-nixos`, `nixos-base`, `dev-tools`, and `vscode-nix-ld`.
- Moved the Nixpkgs compatibility shim to `modules/aspects/system/nixpkgs-compat.nix` and renamed its aspect to `nixpkgs-compat`.
- Replaced the hand-written Den bootstrap with `modules/flake-file.nix`, `flake-file`, and generated `flake.nix` wiring.
- Switched flake package lookups to Den's `inputs'` provider.
- Replaced broad unfree package allowance with Den's package-specific unfree battery for `claude-code` and `unrar`.
- Switched Codex CLI installation from the local tarball overlay to the `codex-cli-nix` flake input with the `codex-cli.cachix.org` substituter.
- Replaced rebuild aliases that used direct `nix` or `nixos-rebuild` commands with explicit `nh os ... -H d-wsl` equivalents where applicable.

### Removed
- Removed the manual Codex overlay and update script.
- Removed the local WSL platform aspect; Den's WSL context provider now imports NixOS-WSL, with only local WSL extras kept in the host aspect.
- Removed the unused root `flake-aspects` input.

## [3.1.0] - 2026-03-22

### Changed
- Completed the migration of `d-wsl` to the new Den-based single-host dendritic layout.
- Replaced the old feature-set and recursive module tree with top-level Den modules plus uniquely named aspect files under `modules/aspects/`.
- Kept the flake single-host focused with a single `modules/hosts.nix` entry for the `dnix-wsl` laptop.
- Reworked the WSL, Home Manager, nix-ld, shell, SSH bootstrap, nix tooling, and Codex overlay behavior into the new aspect structure.
- Updated `README.md` to document the new Den layout, public interface, and Determinate Nix activation flow.

### Fixed
- Moved Determinate Nix into its own dedicated aspect instead of bundling it with base system packages.
- Removed the unsupported `determinate.inputs.nixpkgs.follows = "nixpkgs"` wiring so Determinate can use its own pinned `nixpkgs`, which matches upstream guidance and avoids cache-miss issues.
- Switched the Determinate FlakeHub selector from `/3` to `/*` to align with current Determinate documentation.
- Refreshed `flake.lock` so the Determinate input and its nested `nixpkgs` dependency match the corrected configuration.
- Verified the refactor with `nix flake show`, targeted `nix eval` checks, and a successful `nix build .#nixosConfigurations.dnix-wsl.config.system.build.toplevel --dry-run`.

## [3.0.0] - 2026-03-22

### Breaking
- Replaced the custom `featureSets` and recursive `nixos.nix` / `home.nix` wiring with a Den-based dendritic structure built from `modules/dendritic.nix`, `modules/defaults.nix`, and `modules/hosts.nix`.
- Removed the public `featureSets.wsl`, `self.modules.nixos.*`, and `self.modules.homeManager.*` APIs.
- Deleted the old `modules/configuration/`, `modules/feature-sets/`, `modules/features/`, and `modules/flake-parts/` trees.

### Added
- Top-level Den modules: `dendritic.nix`, `defaults.nix`, `hosts.nix`, `devshell.nix`, and `nh.nix`.
- Uniquely named aspect files under `modules/aspects/` for host, user, WSL, shell, SSH, nix tooling, nix-ld, Codex overlay, and hardware concerns.
- Den host declaration for `dnix-wsl` and user declaration for `nixos`.
- Dedicated `modules/aspects/determinate-nix.nix` for Determinate's NixOS module.

### Changed
- `flake.nix` is now a thin `mkFlake` wrapper over `inputs.import-tree ./modules`.
- The single-host hardware configuration now lives directly in `modules/aspects/dnix-wsl.nix`.
- `scripts/update-codex-overlay.sh` now targets `modules/aspects/codex-overlay.nix` by default.
- `README.md` was rewritten to describe the Den-based structure and new public interface.
- The `determinate` flake input no longer forces `inputs.nixpkgs.follows`, matching Determinate's cache guidance.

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
