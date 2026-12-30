#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

# Installs yay if its not installed
if ! command -v yay >/dev/null; then
    sudo pacman -S --needed base-devel git
    tmp=$(mktemp -d)
    git clone https://aur.archlinux.org/yay.git "$tmp/yay"
    (cd "$tmp/yay" && makepkg -si)
    rm -rf "$tmp"
fi

touch "$HOME/.gitconfig"
yay -S --needed - <packages.txt

systemctl --user enable app-com.mitchellh.ghostty.service \
    hyprpolkitagent.service \
    cliphist.service \
    hypridle.service \
    quickshell.service \
    ssh-agent.socket

chsh -s "$(command -v zsh)"

curl -fsSL https://mise.run | sh
"$HOME/.local/bin/mise" install

curl -fsSL https://opencode.ai/v2/install | bash -s -- --no-modify-path

# Login screen, starts on the next boot
sudo install -Dm644 greetd.toml /etc/greetd/config.toml
sudo systemctl enable greetd.service

# Runs the Timeshift snapshot schedule
sudo systemctl enable --now cronie.service

# Cleans the package cache weekly, keeps 3 versions
sudo systemctl enable --now paccache.timer
