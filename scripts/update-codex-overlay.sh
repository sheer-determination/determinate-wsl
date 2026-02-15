#!/usr/bin/env bash
set -euo pipefail

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  cat <<'EOF'
Usage: scripts/update-codex-overlay.sh [path-to-nixos.nix]

Updates the Codex overlay in modules/features/core/system/nixos.nix by:
1. Resolving latest tag and asset URL from the GitHub Releases API.
2. Prefetching the tarball with Nix to compute a new sha256.
3. Rewriting version/url/sha256 in the codex derivation block.

Optional:
- Set GITHUB_TOKEN to avoid unauthenticated GitHub API rate limits.
EOF
  exit 0
fi

require_cmd() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "Missing required command: $1" >&2
    exit 1
  fi
}

require_cmd curl
require_cmd nix
require_cmd perl

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
target_file="${1:-$repo_root/modules/features/core/system/nixos.nix}"

if [[ ! -f "$target_file" ]]; then
  echo "Target file not found: $target_file" >&2
  exit 1
fi

asset_name="codex-x86_64-unknown-linux-musl.tar.gz"
release_api_url="https://api.github.com/repos/openai/codex/releases/latest"

echo "Resolving latest Codex release metadata..."
curl_args=(
  -fsSL
  -H "Accept: application/vnd.github+json"
  -H "X-GitHub-Api-Version: 2022-11-28"
)

if [[ -n "${GITHUB_TOKEN:-}" ]]; then
  curl_args+=(-H "Authorization: Bearer ${GITHUB_TOKEN}")
fi

release_json="$(curl "${curl_args[@]}" "$release_api_url")"

tag="$(printf '%s' "$release_json" | perl -0777 -ne '
  if (/"tag_name"\s*:\s*"([^"]+)"/s) {
    print $1;
  }
')"

effective_url="$(printf '%s' "$release_json" | perl -0777 -ne '
  if (/"browser_download_url"\s*:\s*"([^"]*codex-x86_64-unknown-linux-musl\.tar\.gz)"/s) {
    print $1;
  }
')"

if [[ -z "$tag" ]]; then
  echo "Could not extract release tag from GitHub API response." >&2
  exit 1
fi

if [[ -z "$effective_url" ]]; then
  echo "Could not extract ${asset_name} download URL from GitHub API response." >&2
  exit 1
fi

version="${tag#rust-v}"
version="${version#v}"

echo "Prefetching $effective_url ..."
prefetch_json="$(nix store prefetch-file --json "$effective_url")"
hash="$(printf '%s\n' "$prefetch_json" | sed -n 's/.*"hash"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')"

if [[ ! "$hash" =~ ^sha256- ]]; then
  echo "Could not parse sha256 hash from nix prefetch output." >&2
  exit 1
fi

echo "Patching $target_file ..."
export CODER_TARGET_FILE="$target_file"
export CODER_VERSION="$version"
export CODER_URL="$effective_url"
export CODER_HASH="$hash"

perl -0777 -i -pe '
  BEGIN {
    $version = $ENV{"CODER_VERSION"};
    $url = $ENV{"CODER_URL"};
    $hash = $ENV{"CODER_HASH"};
  }

  $changed = s#(codex = prev\.stdenvNoCC\.mkDerivation \{\n\s+pname = "codex";\n\s+version = ")[^"]+(";\n\s+src = prev\.fetchurl \{\n\s+url = ")[^"]+(";\n\s+sha256 = ")[^"]+(";)#$1$version$2$url$3$hash$4#s;

  if (!$changed) {
    die "Could not locate codex overlay block in $ARGV\n";
  }
' "$target_file"

echo "Updated Codex overlay:"
echo "  version: $version"
echo "  url:     $effective_url"
echo "  sha256:  $hash"
