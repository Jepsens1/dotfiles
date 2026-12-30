# Dotfiles

Arch + Hyprland config. Each top-level directory is a GNU Stow package. `install.sh`, `packages.txt`, `greetd.toml`, `README.md`, `MIGRATION.md`, `THIRD_PARTY_NOTICES.md`, and `AGENTS.md` are not.

## New machine

To update a machine that still has Waybar and Walker, follow `MIGRATION.md` instead.

```bash
sudo pacman -S --needed git stow
git clone https://github.com/Jepsens1/dotfiles.git ~/dotfiles
cd ~/dotfiles
stow --no-folding */
./install.sh
~/.local/bin/theme-apply tokyo-night
```

`--no-folding` is only needed on that first stow. It keeps missing directories from becoming one symlink into the repo, so `mise` and `theme-apply` do not write into git. Later restows do not need the flag while those directories exist. Git and Stow are bootstrapped first because they are needed to clone and stow the dotfiles; Stow is also listed in `packages.txt`. Run `install.sh` as your normal user, not as root. It asks for your password if `yay` is missing, installs the packages, mise, and OpenCode; enables the Ghostty, hyprpolkitagent, cliphist, hypridle, and Quickshell user services and the SSH agent socket; sets your login shell to Zsh with `chsh`; copies the login screen config to `/etc` and enables greetd; and enables cronie for Timeshift and the weekly package cache cleanup. `chsh` and `sudo` may ask for your password. The new shell takes effect on your next login, and the login screen on the next boot.

The final command generates theme files from the TTY before you log in to Hyprland. `install.sh` does not generate them. Hyprland will not start without `~/.config/hypr/custom/colors.lua`.

A wallpaper is optional. GTK reload may fail in the TTY. That is fine if `colors.lua` was written.

## Hyprland session

UWSM is included in `packages.txt`; the login screen starts it by default. If you pick a session with `F3`, choose **Hyprland (uwsm-managed)**.

The login screen is greetd with tuigreet. Its config is `greetd.toml`, which `install.sh` copies to `/etc/greetd/config.toml`. Stow only handles `$HOME`, so copy it again after a change:

```bash
sudo install -Dm644 greetd.toml /etc/greetd/config.toml
```

Only one display manager can be enabled. If the machine already uses another one, such as SDDM, disable it before running `install.sh`. If the login screen fails, press `Ctrl + Alt + F2`, log in, and run `sudo systemctl disable greetd`. After a reboot, log in on the first TTY and start Hyprland with `uwsm start hyprland.desktop`.

`ufw` is installed and not enabled. Enable it on a machine you own. Skip that on a work network that already has firewall rules.

## Git

The `git` package holds the shared settings, in `~/.config/git/config`. Name, email, signing key, and login belong in `~/.gitconfig` on each machine, which is not in this repo and wins if both files have the same setting:

```bash
touch ~/.gitconfig
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```

`install.sh` creates the file. Without it, `git config --global` and `gh` write to the shared file. Diffs need `git-delta`.

## Snapshots

Timeshift saves the system so a bad update can be undone. `install.sh` installs it and enables `cronie`, which runs the schedule. The settings contain the disk's ID, so they are not in this repo. Open Timeshift once on each machine and choose:

- **Type:** BTRFS if `findmnt -no FSROOT /` prints `/@`, otherwise RSYNC.
- **Levels:** 5 daily and 3 weekly.
- **Home folders:** exclude all. In BTRFS mode, leave out `@home`.
- **Filters:** RSYNC only. Exclude `/var/lib/libvirt/images/**`, `/var/cache/pacman/pkg/**`, and `/usr/share/ollama/**`.

Run `sudo timeshift --create --comments "Before update"` before a big update and `sudo timeshift --restore` to go back. Snapshots are on the same disk and leave out `$HOME`, so they do not replace a backup of your own files.

In BTRFS mode, snapshots do not include `/boot` when it is its own partition. If the machine does not start after a restore, start an Arch USB stick, use `arch-chroot`, and install the kernel again.

`system-update` takes a snapshot and then runs `yay -Syu`. The updates button in the bar runs it too.

## Spare kernel

`linux-lts` is an older, well-tested kernel to start if a kernel update fails. It is not in `packages.txt`, because the graphics driver and boot loader depend on the machine.

```bash
sudo pacman -S linux-lts linux-lts-headers
```

Every driver outside the kernel must exist for both kernels. `*-dkms` packages, such as `nvidia-open-dkms`, are built for both when the headers are installed. With `nvidia-open`, also install `nvidia-open-lts`. Check with `dkms status`.

GRUB puts `linux-lts` first, so set the normal kernel as the default in `/etc/default/grub`, and leave time to choose:

```bash
GRUB_TOP_LEVEL="/boot/vmlinuz-linux"
GRUB_TIMEOUT=10
```

Then update the menu:

```bash
sudo grub-mkconfig -o /boot/grub/grub.cfg
```

To use the spare kernel, choose **Advanced options for Arch Linux** and then **linux-lts**. systemd-boot needs its own entry instead.

## Monitors and keyboard

Monitors are detected automatically. If the size, refresh rate, or scale is wrong, add the monitor to `hypr/.config/hypr/modules/monitors.lua`. `hyprctl monitors` prints its name and description. All machines share this file, because Hyprland ignores monitors that are not connected.

The keyboard layout is `dk`, set in `hypr/.config/hypr/modules/input.lua` and by `/etc/vconsole.conf` for the login screen.

## Neovim

On first launch, lazy.nvim installs the configured plugins.

Mason automatically installs the configured LSP servers. Install Conform's formatters with:

```vim
:MasonInstall stylua ruff prettierd prettier clang-format csharpier shfmt
```

## Tmux

Install [TPM](https://github.com/tmux-plugins/tpm) and fetch the configured plugins (`prefix` + `I`, which is `Ctrl+S` then `Shift+I`):

```bash
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

## Themes

Super+Shift+T opens the theme menu. Pick a theme, then a wallpaper from that theme only. A theme uses the palette in `theme/.config/theme/themes/<id>/colors.toml`.

To add a theme, copy `tokyo-night` and keep the same role keys. Change the hex values. Do not invent colors. Use that theme's published palette. Native names, such as `iris` or `mauve`, go in the comments, not in the keys. The wallpaper folder must have the same name:

```text
theme/.config/theme/themes/<id>/colors.toml
theme/.config/theme/themes/<id>/ghostty          # optional, official terminal theme
theme/.config/theme/themes/<id>/vscode.json      # optional, official editor theme
theme/.config/theme/themes/<id>/neovim.lua       # optional, lazy.nvim plugin spec
theme/.local/share/wallpapers/<id>/
```

`ghostty` is copied as-is. Leave it out only if the theme has no official Ghostty file. `color0` through `color15` in `colors.toml` should match that file. Firefox does not use that order. `pywalfox.json.tpl` puts `background`, `accent`, `magenta`, and `foreground` in the slots Pywalfox reads.

`vscode.json` names an editor theme and its extension. `theme-apply` installs the extension if it is missing and sets it in VSCodium. Set `opencode` in `colors.toml` to a built-in OpenCode theme name, such as `tokyonight`.

`neovim.lua` is a lazy.nvim plugin spec that sets the theme's colorscheme. `theme-apply` records its path in `~/.cache/theme/neovim-spec`; themes without one fall back to Tokyo Night. Restart Neovim after switching themes.

Restow after adding the files. Restart Quickshell with `systemctl --user restart quickshell.service` so the theme menu shows the new theme.

## After install

Firefox colors need the Pywalfox add-on. The native app comes from mise.

1. Install [Pywalfox](https://addons.mozilla.org/firefox/addon/pywalfox/).
2. From a shell where mise is active, run `pywalfox install`.
3. Restart Firefox and fetch colors.

## Stow again

From `~/dotfiles`, after you add a file to a package, restow only that package. For example:

```bash
stow -R hypr
```

`-R` replaces the old links. Do not use `--adopt` unless you mean to pull a home file into the repo.
