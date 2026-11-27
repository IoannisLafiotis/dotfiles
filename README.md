# Dotfiles for Dev Containers

The starter container uses Ubuntu 24.04 and includes Git, zsh, tmux, ripgrep,
fd, fzf, and jq. The installer adds shared zsh and tmux settings to the
container user’s home and preserves the existing lines in both startup files.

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

See the [VS Code Dev Containers documentation](https://code.visualstudio.com/docs/devcontainers/containers#_personalizing-with-dotfile-repositories).
