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

On macOS, install Homebrew and the Xcode Command Line Tools
(`xcode-select --install`). On Fedora, the installer uses DNF and prompts for
`sudo` as needed.

```sh
bash install.sh --packages
```

The installer reads [Brewfile](Brewfile) on macOS and
[packages.fedora](packages.fedora) on Fedora. On other Linux distributions,
install equivalent packages using your distribution's package manager, then
run the same config and plugin steps below.

See the [LazyVim prerequisites](https://www.lazyvim.org/) for the supported
Neovim version and parser build requirements.

Install WezTerm separately if you use it. On macOS, run
`brew install --cask wezterm`. On Fedora, follow
[WezTerm's Linux installation instructions](https://wezterm.org/install/linux.html).

Apply the configs from the checkout.

```sh
bash install.sh --zsh-plugins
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

Run `bash install.sh --zsh-plugins` to clone Oh My Zsh, Powerlevel10k,
and the plugins below from their upstream repositories and apply the shared
configuration. Existing checkouts are reused. Use `bash install.sh` to
refresh the shared config after pulling updates.

| Component | Role |
| --- | --- |
| [Oh My Zsh](https://github.com/ohmyzsh/ohmyzsh) and its bundled `git` plugin | Shell framework and Git shortcuts |
| [Powerlevel10k](https://github.com/romkatv/powerlevel10k) | Prompt theme. Run `p10k configure` to customize it |
| [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions) | Inline suggestions from history |
| [zsh-autocomplete](https://github.com/marlonrichert/zsh-autocomplete) | Completion as you type |
| [fast-syntax-highlighting](https://github.com/zdharma-continuum/fast-syntax-highlighting) | Default syntax highlighter for fresh installs |
| [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting) | Alternate highlighter, also installed |
| [autoenv](https://github.com/hyperupcall/autoenv) | Loads project environment settings on directory entry |

When an existing `.zshrc` has already loaded Oh My Zsh, the shared config
keeps that shell's plugin list and theme. The shared config enables autoenv
when its checkout is present. On a fresh install, use
`DOTFILES_ZSH_HIGHLIGHTER=zsh-syntax-highlighting` before the shared config
source line to switch highlighters.

Autoenv reads a project's `.env` as shell code and asks for authorization
before running it. Review the file before authorizing it. Use project Dev
Containers for language runtimes and version managers.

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
