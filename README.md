### Overview

Dotfiles for provisioning my Alloy coding environment in MacOS

### Setup

`git clone` this repo into your home directory. From `~/.dotfiles` directory, run any of the following `make` targets. The default `make` runs all of them.

#### make symlink

This target will create symlinks to several config files such as `.gitconfig`, `.zshrc` and `.zprofile`

Note that the target will overwrite any existing files or symlinks in the listed directory.

#### make brew_install

This target will install:

* the Homebrew package manager
* the Xcode CLI
* Brew formulae and Mac app store applications from `Brewfile`.

#### make mise_install

With mise already installed, this target installs the configured tools and
refreshes shell completions. `make symlink` links `mise.toml` to `~/mise.toml`, making
these tool defaults available throughout your home directory. Project configs
can override them.

The existing `~/.config/mise/config.toml` and its IT-managed hooks are preserved.
`~/mise.toml` takes precedence over tool defaults in that global config.

#### make krew_install

This target will install the `krew` plugins listed here in `krew-plugins.txt`

#### make completions

Generates zsh completions for Argo, Argo CD, eksctl, Helm, Istio, kind, kubectl,
stern, and mise in
`~/.dotfiles/completions` (gitignored). `.zshrc` loads them through `fpath` and `compinit`, without
running the generators on each shell startup. Run this target once before
reloading your shell, and again after tool upgrades. `make mise_install` runs it
automatically. All nine tools must already be installed and available on `PATH`.

Terraform uses its built-in completion through `bashcompinit`. Docker completions
are supplied by the OMZ Docker plugin through its cache directory in `fpath`.
`make symlink` links the stored Poetry completion into `~/.zfunc`.
