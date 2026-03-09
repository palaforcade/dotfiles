# dotfiles

My macOS configuration files, managed with [GNU Stow](https://www.gnu.org/software/stow/).

## Structure

```
dotfiles/
├── git/          # Git configuration
│   └── .gitconfig
├── tmux/         # tmux configuration
│   └── .tmux.conf
└── zsh/          # Zsh configuration
    ├── .p10k.zsh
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

This installs Stow (if needed) and symlinks all configs to your home directory.

## Usage

```bash
# Add a single package
stow -t ~ tmux

# Remove a package
stow -D -t ~ tmux

# Re-stow after changes
stow -R -t ~ tmux
```
