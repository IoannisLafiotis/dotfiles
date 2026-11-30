#!/usr/bin/env bash
set -euo pipefail

repo_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
app_config_dir=${XDG_CONFIG_HOME:-"$HOME/.config"}

link_config() {
    local source=$1 destination=$2
    if [[ -L "$destination" && "$(readlink "$destination")" == "$source" ]]; then
        return
    fi
    if [[ -e "$destination" || -L "$destination" ]]; then
        printf 'Keeping existing configuration at %s\n' "$destination"
        return
    fi
    mkdir -p -- "$(dirname -- "$destination")"
    ln -s -- "$source" "$destination"
}

case "${1:-}" in
    --packages)
        case "$(uname -s)" in
            Darwin) brew bundle install --no-upgrade --file="$repo_dir/Brewfile" ;;
            Linux)
                if ! command -v dnf >/dev/null 2>&1; then
                    printf 'The Linux package list requires DNF. Install the host tools for your distribution first.\n' >&2
                    exit 1
                fi
                xargs sudo dnf install < "$repo_dir/packages.fedora"
                ;;
            *) printf 'Package installation supports macOS and Fedora.\n' >&2; exit 1 ;;
        esac
        exit
        ;;
    --zsh-plugins)
        clone_if_missing() {
            local repository=$1 destination=$2
            if [[ -e "$destination" || -L "$destination" ]]; then
                return
            fi
            mkdir -p -- "$(dirname -- "$destination")"
            git clone --depth 1 -- "https://github.com/$repository.git" "$destination"
        }

        zsh_dir=${ZSH:-"$HOME/.oh-my-zsh"}
        custom_dir=${ZSH_CUSTOM:-"$zsh_dir/custom"}
        clone_if_missing ohmyzsh/ohmyzsh "$zsh_dir"
        clone_if_missing romkatv/powerlevel10k "$custom_dir/themes/powerlevel10k"
        clone_if_missing zsh-users/zsh-autosuggestions "$custom_dir/plugins/zsh-autosuggestions"
        clone_if_missing zsh-users/zsh-syntax-highlighting "$custom_dir/plugins/zsh-syntax-highlighting"
        clone_if_missing zdharma-continuum/fast-syntax-highlighting "$custom_dir/plugins/fast-syntax-highlighting"
        clone_if_missing marlonrichert/zsh-autocomplete "$custom_dir/plugins/zsh-autocomplete"
        clone_if_missing hyperupcall/autoenv "$HOME/.autoenv"
        ;;
    --wezterm)
        link_config "$repo_dir/config/wezterm/background.jpg" "$app_config_dir/wezterm/background.jpg"
        link_config "$repo_dir/config/wezterm/wezterm.lua" "$app_config_dir/wezterm/wezterm.lua"
        exit
        ;;
    "") ;;
    *) printf 'Usage: %s [--packages | --zsh-plugins | --wezterm]\n' "$0" >&2; exit 2 ;;
esac

config_dir="$HOME/.config/dotfiles"
mkdir -p -- "$config_dir"
install -m 0644 "$repo_dir/config/zshrc" "$config_dir/zshrc"

add_source_line() {
    local startup_file=$1 source_line=$2
    if [[ -f "$startup_file" ]] && grep -Fxq -- "$source_line" "$startup_file"; then
        return
    fi
    printf '\n%s\n' "$source_line" >> "$startup_file"
}

add_source_line "${ZDOTDIR:-$HOME}/.zshrc" 'source "$HOME/.config/dotfiles/zshrc"'
if command -v tmux >/dev/null 2>&1; then
    install -m 0644 "$repo_dir/config/tmux.conf" "$config_dir/tmux.conf"
    add_source_line "$HOME/.tmux.conf" 'source-file ~/.config/dotfiles/tmux.conf'
fi
link_config "$repo_dir/config/nvim" "$app_config_dir/nvim"
