#!/usr/bin/env bash
set -e

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

# Install Homebrew if not present
if ! command -v brew &>/dev/null; then
  echo "Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

# Install stow if not present
if ! command -v stow &>/dev/null; then
  echo "Installing GNU Stow..."
  brew install stow
fi

# Stow each package
cd "$DOTFILES_DIR"
for dir in */; do
  pkg="${dir%/}"
  echo "Stowing $pkg..."
  stow -v -t "$HOME" "$pkg"
done

echo "Done! All dotfiles are symlinked."
