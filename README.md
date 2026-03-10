# dotfiles

My macOS configuration files, managed with [GNU Stow](https://www.gnu.org/software/stow/).

## Structure

```
dotfiles/
├── git/              # Git configuration
│   └── .gitconfig
├── starship/         # Starship prompt
│   └── .config/
│       └── starship.toml
├── tmux/             # tmux configuration
│   └── .tmux.conf
└── zsh/              # Zsh configuration
    ├── .zprofile
    ├── .zshenv
    └── .zshrc
```

Each directory is a Stow package that mirrors `$HOME`.

## Install

```bash
git clone git@github.com:palaforcade/dotfiles.git ~/GitHub/dotfiles
cd ~/GitHub/dotfiles
./install.sh
```

This installs dependencies (Stow, Starship, zsh plugins) and symlinks all configs to your home directory.

## Usage

```bash
# Add a single package
stow -t ~ tmux

# Remove a package
stow -D -t ~ tmux

# Re-stow after changes
stow -R -t ~ tmux
```
