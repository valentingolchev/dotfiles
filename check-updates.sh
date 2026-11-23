#!/bin/bash
# Check installed vs latest versions of nix and home-manager.
set -euo pipefail

gh_curl() { # adds auth header if GITHUB_TOKEN set (avoids rate limit)
  if [ -n "${GITHUB_TOKEN:-}" ]; then
    curl -sSfL -H "Authorization: Bearer $GITHUB_TOKEN" -H "Accept: application/vnd.github+json" "$@"
  else
    curl -sSfL -H "Accept: application/vnd.github+json" "$@"
  fi
}

latest_github_release() { # owner repo -> tag (without leading v if any)
  local tag
  tag=$(gh_curl "https://api.github.com/repos/$1/$2/releases/latest" 2>/dev/null \
    | grep -m1 '"tag_name"' | sed -E 's/.*"tag_name": "([^"]+)".*/\1/' || true)
  if [ -z "$tag" ]; then # repos without "releases" (e.g. NixOS/nix): fall back to tags
    tag=$(gh_curl "https://api.github.com/repos/$1/$2/tags?per_page=100" 2>/dev/null \
      | grep -m1 '"name"' | sed -E 's/.*"name": "([^"]+)".*/\1/' || true)
  fi
  echo "${tag:-unknown}"
}

norm() { echo "$1" | sed -E 's/^v//'; }

echo "== nix =="
if command -v nix >/dev/null 2>&1; then
  installed=$(nix --version 2>/dev/null | awk '{print $NF}')
  echo "installed: $installed"
else
  echo "installed: (not found)"
fi
latest=$(latest_github_release NixOS nix || echo "unknown")
echo "latest:    $(norm "$latest")"

echo ""
echo "== home-manager =="
if command -v home-manager >/dev/null 2>&1; then
  installed=$(home-manager --version 2>/dev/null | awk '{print $NF}')
  echo "installed: $installed"
else
  echo "installed: (not found)"
fi
latest=$(latest_github_release nix-community home-manager || echo "unknown")
echo "latest:    $(norm "$latest")"

echo ""
echo "== nixpkgs flake input =="
if [ -f flake.lock ]; then
  locked=$(grep -A3 '"nixpkgs"' flake.lock | grep -m1 '"rev"' | sed -E 's/.*"rev": "([^"]+)".*/\1/')
  echo "locked rev: $locked"
  latest=$(gh_curl "https://api.github.com/repos/NixOS/nixpkgs/commits/nixos-unstable" 2>/dev/null | grep -m1 '"sha"' | sed -E 's/.*"sha": "([^"]+)".*/\1/' || true)
  if [ -z "$latest" ]; then
    latest=$(gh_curl "https://api.github.com/repos/NixOS/nixpkgs/git/refs/heads/nixos-unstable" 2>/dev/null | grep -m1 '"sha"' | sed -E 's/.*"sha": "([^"]+)".*/\1/' || true)
  fi
  echo "nixos-unstable HEAD: $latest"
  [ "$locked" = "$latest" ] && echo "nixpkgs: up to date" || echo "nixpkgs: update available -> nix flake update nixpkgs"
fi
