# Dotfiles for Dev Containers

The starter container uses Ubuntu 24.04 and includes Neovim, the Tree-sitter
CLI, Git, zsh, tmux, ripgrep, fd, fzf, bat, and jq. The installer adds the zsh
and tmux settings and links the LazyVim configuration, including its plugin lockfile.
It preserves existing startup entries and any existing Neovim configuration.

## Run the dev container on a fresh computer

1. Install Git and VS Code. For Docker, use Docker Desktop on macOS or Windows,
   Colima on macOS, or Docker Engine on Linux. Start your chosen runtime and run
   `docker info` in a host terminal to confirm your user account can reach it.
2. Install the Microsoft **Dev Containers** extension in VS Code
   (`ms-vscode-remote.remote-containers`).
3. Clone this repository from a host terminal. If prompted, authenticate with a
   GitHub account that has access to the repository.

   ```sh
   git clone https://github.com/IoannisLafiotis/dotfiles.git
   cd dotfiles
   ```

4. Open the `dotfiles` folder in VS Code. Open the Command Palette with `F1`
   and select **Dev Containers: Reopen in Container**. Wait for the first build
   and for `install.sh` to finish as the `vscode` user.
5. Open a new VS Code terminal. It starts in zsh inside the container. Run
   these checks and then open Neovim to let LazyVim install its plugins.

   ```sh
   command -v zsh git tmux rg fd fzf tree-sitter nvim
   bat --version
   jq --version
   nvim
   ```

After pulling changes to `.devcontainer/`, run **Dev Containers: Rebuild Container**
from the Command Palette to pick up the updated tools.

See the [VS Code Dev Containers tutorial](https://code.visualstudio.com/docs/devcontainers/tutorial).

### Use Colima on macOS

Colima is a command-line option for running Docker on macOS. It uses Lima to
start a Linux VM that runs Docker Engine. With Homebrew installed, run these
commands in your Mac terminal.

```sh
brew install colima docker
colima start
docker info
```

Once `docker info` succeeds, continue with the same Dev Containers setup above.
The same `.devcontainer/` and dotfiles work with Colima, Docker Desktop, and
Docker Engine on Linux. Run `colima start` whenever the VM is stopped and you
want to use your dev containers again. See the [Colima documentation](https://github.com/abiosoft/colima#readme).

## How development works

```mermaid
flowchart LR
    subgraph Host[Your computer]
        Repo[Local Git checkout]
        VSCode[VS Code with Dev Containers]
        Docker[Docker]
    end

    subgraph Container[Ubuntu dev container]
        Workspace[Mounted workspace]
        Setup[install.sh sets up zsh, tmux, and LazyVim]
        Tools[Development tools run as the vscode user]
    end

    VSCode -->|Reopen in Container| Docker
    Docker -->|Builds the image and starts the container| Workspace
    Repo <-->|Same files through a bind mount| Workspace
    Workspace -->|Runs once when the container is created| Setup
    Setup --> Tools
    VSCode -->|Connects editor and terminal| Tools
    Tools -->|Read and edit project files| Workspace
```

Edits made from the container are saved to the local checkout. The container
provides the shell and development tools, so you can run commands from the
VS Code terminal against those same files. The same workflow applies to other
projects with their own dev container configuration.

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
