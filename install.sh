#!/usr/bin/env bash
set -euo pipefail

repo_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
config_dir="$HOME/.config/dotfiles"
mkdir -p -- "$config_dir"
install -m 0644 "$repo_dir/config/zshrc" "$config_dir/zshrc"
install -m 0644 "$repo_dir/config/tmux.conf" "$config_dir/tmux.conf"

add_source_line() {
    local startup_file=$1 source_line=$2
    if [[ -f "$startup_file" ]] && grep -Fxq -- "$source_line" "$startup_file"; then
        return
    fi
    printf '\n%s\n' "$source_line" >> "$startup_file"
}

add_source_line "${ZDOTDIR:-$HOME}/.zshrc" 'source "$HOME/.config/dotfiles/zshrc"'
add_source_line "$HOME/.tmux.conf" 'source-file ~/.config/dotfiles/tmux.conf'
