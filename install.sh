#!/usr/bin/env bash
set -e

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

# Install Homebrew if not present
if ! command -v brew &>/dev/null; then
  echo "Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

# Install dependencies
echo "Installing dependencies..."
brew install stow starship zsh-autosuggestions zsh-syntax-highlighting zsh-completions

# Stow each package
cd "$DOTFILES_DIR"
for dir in */; do
  pkg="${dir%/}"
  echo "Stowing $pkg..."
  stow -v -t "$HOME" "$pkg"
done

echo "Done! All dotfiles are symlinked."
