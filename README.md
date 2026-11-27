# Dotfiles for Dev Containers

The starter container uses Ubuntu 24.04 and includes Neovim, the Tree-sitter
CLI, Git, zsh, tmux, ripgrep, fd, fzf, and jq. The installer adds the zsh and tmux settings
and links the LazyVim configuration, including its plugin lockfile.
It preserves existing startup entries and any existing Neovim configuration.

## Try it locally

Open this repo in VS Code and run **Dev Containers: Reopen in Container**.
The configuration builds the tools and runs `install.sh` as the `vscode` user.

## Use it in other containers

After publishing the repo, add these settings to your VS Code User Settings.
Replace `OWNER` with your GitHub username or organization.

```json
{
  "dotfiles.repository": "https://github.com/OWNER/dotfiles.git",
  "dotfiles.targetPath": "~/dotfiles",
  "dotfiles.installCommand": "install.sh"
}
```

The installer applies the configuration in newly created containers. The
container image supplies the binaries. For a new Ubuntu-based project, copy
`.devcontainer/` and remove its `postCreateCommand` when using the VS Code
dotfiles settings. For an existing project, add the packages you need to
its existing build and retain its project setup commands and runtime versions.

Open `nvim` to let LazyVim install its plugins. Language tooling depends on the
runtimes available in each project. Run `:Lazy restore` to return installed
plugins to the versions in `config/nvim/lazy-lock.json`.

## Use WezTerm on the host

On macOS or Linux, run `./install.sh --wezterm` to link the WezTerm
configuration and background image. The installer keeps any existing files
at the destination.

On Windows, copy both files from `config/wezterm/` into
`%USERPROFILE%\.config\wezterm\`. Keep `wezterm.lua` and `background.jpg`
together because the configuration loads the image from its own folder.

If you already have a WezTerm configuration, preview the repo's settings with
`wezterm --config-file config/wezterm/wezterm.lua start` from the repo root.

See the [VS Code Dev Containers documentation](https://code.visualstudio.com/docs/devcontainers/containers#_personalizing-with-dotfile-repositories).
