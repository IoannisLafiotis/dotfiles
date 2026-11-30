# Laptop dotfiles

This repository contains shared Zsh settings, a basic tmux config, the
LazyVim setup, and a WezTerm config with its background image. Project-specific
Dev Container definitions live with their projects.

## Clone and install

Clone the repo first. On Fedora, install Git with `sudo dnf install git`
if you need it to clone.

```sh
git clone https://github.com/IoannisLafiotis/dotfiles.git "$HOME/.config/dotfiles-source"
cd "$HOME/.config/dotfiles-source"
```

The package lists include eza for directory listings, jq for JSON, bat for
file previews, and the other shell and editor tools.

On macOS, install the Xcode Command Line Tools for a C compiler, then use Homebrew.

```sh
xcode-select --install
brew bundle install --no-upgrade --file=Brewfile
```

On Fedora, use DNF.

```sh
xargs sudo dnf install < packages.fedora
```

See the [LazyVim prerequisites](https://www.lazyvim.org/) for the supported
Neovim version and parser build requirements.

Install WezTerm separately if you use it. On macOS, run
`brew install --cask wezterm`. On Fedora, follow
[WezTerm's Linux installation instructions](https://wezterm.org/install/linux.html).

Apply the configs from the checkout.

```sh
bash install.sh
bash install.sh --wezterm
```

The last command installs the optional WezTerm files. The main installer copies
the shared Zsh and tmux settings into `~/.config/dotfiles/`, adds source lines
to the startup files, and links the Neovim config when its destination is free.
It keeps existing Neovim and WezTerm files. Open a new Zsh session, and open
Neovim and run `:Lazy restore` to install the locked plugin revisions.

To update the checkout and refresh the installed files, run the following.

```sh
git -C "$HOME/.config/dotfiles-source" pull --ff-only &&
  bash "$HOME/.config/dotfiles-source/install.sh"
```

## Plugin inventory

### Zsh

The current Mac loads these through Oh My Zsh. The shared Zsh file provides
aliases, completion initialization, and the `vf` file picker. To reproduce the
Mac's shell setup, install [Oh My Zsh](https://ohmyz.sh/), add the desired
plugins to its custom plugins directory using the upstream instructions,
and enable them in the local `plugins=(...)` list. If using package-managed
plugins, follow their sourcing instructions to load each plugin once.
`zsh-autocomplete` needs to load before completion initialization.

| Component | How to install |
| --- | --- |
| `git` plugin | Included with Oh My Zsh |
| [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions) | Upstream or `brew install zsh-autosuggestions` |
| [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting) | Upstream, `brew install zsh-syntax-highlighting`, or `sudo dnf install zsh-syntax-highlighting` |
| [fast-syntax-highlighting](https://github.com/zdharma-continuum/fast-syntax-highlighting) | Upstream |
| [zsh-autocomplete](https://github.com/marlonrichert/zsh-autocomplete) | Upstream or `brew install zsh-autocomplete` |
| [Powerlevel10k](https://github.com/romkatv/powerlevel10k) (prompt theme) | Upstream Oh My Zsh installation |

### Neovim

The [lockfile](config/nvim/lazy-lock.json) lists all installed Neovim plugins
and their pinned revisions. [Plugin specs](config/nvim/lua/plugins/) configure
the local additions. Lazy.nvim installs the plugins. Install external tools
for the features you use, such as `lazygit`, `lazydocker`, `kubectl`, or
the Dev Container CLI for projects that use it. Run `:checkhealth` to see
which tools Neovim can find.

### tmux

The current Mac has [TPM](https://github.com/tmux-plugins/tpm) and the
following plugin checkouts. The repo's basic tmux config does not load them.
For a setup that uses these plugins, install TPM, add the chosen repositories
as `@plugin` entries in your local tmux config, and use TPM's
prefix followed by `I` to install them.

- `jonmosco/kube-tmux`
- `tony-sol/tmux-kubectx`
- `erikw/tmux-powerline`
- `tmux-plugins/tmux-resurrect`
- `tmux-plugins/tmux-sensible`
- `omerxx/tmux-sessionx`
- `tmux-plugins/tmux-sidebar`
- `aserowy/tmux.nvim`
- `janoamaral/tokyo-night-tmux`
