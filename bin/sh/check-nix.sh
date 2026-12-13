#!/usr/bin/env bash
# Evaluate only the files used by the flake, including unstaged modules.
set -euo pipefail
cd "$(dirname "$0")/../.."
case "${1:-}" in
  ""|--update) ;;
  *) echo "Usage: $0 [--update]" >&2; exit 2 ;;
esac

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cp flake.nix flake.lock "$work/"
cp -R modules "$work/"
for file in vim/vimrc nvim/init.lua git/config git/ignore zsh/abbr.zsh zsh/prompt.zsh; do
  mkdir -p "$work/${file%/*}"
  cp "$file" "$work/$file"
done

(
  cd "$work"
  if [[ ${1:-} == --update ]]; then
    nix flake update nixpkgs nixos nixos-wsl nix-darwin home-manager
  fi
  for target in homeConfigurations.{mac,lnx,wsl}.activationPackage \
    darwinConfigurations.mini.system \
    nixosConfigurations.{lenovo,wsl,wsldkr}.config.system.build.toplevel
  do
    echo "$target"
    nix eval --no-update-lock-file ".#$target.drvPath"
  done
)
if [[ ${1:-} == --update ]]; then
  cp "$work/flake.lock" flake.lock
fi
