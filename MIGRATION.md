# Update an older machine

For a machine that still runs these dotfiles with Waybar, SwayNC, Walker, and Elephant. Read this on GitHub: **do not run `git pull`**. Step 3 gets the new version in a safe order.

Sit at the machine, not in a remote session. Set aside an hour or two. After steps 2, 3, 5, and 6 you can stop and continue another day. Do not run `install.sh`; it is for new machines.

Using Claude Code? Start with: "Read MIGRATION.md on GitHub and help me with step 1. Do not pull."

## 1. Look first

Change nothing yet. Save the output.

```bash
cd ~/dotfiles
git status --short
git diff
git log -1 --oneline
hyprctl monitors all
findmnt /
df -h / /boot
pacman -Qq | grep -E '^linux|nvidia|dkms|grub'
systemctl status display-manager --no-pager
ls /boot
cat ~/.zprofile
```

- [ ] I know the monitor names, sizes, and scales
- [ ] I know which local changes this machine has
- [ ] I know the boot loader (GRUB or systemd-boot), the graphics driver, and how I log in today
- [ ] `Ctrl + Alt + F2` gives a text login that works; `Ctrl + Alt + F1` goes back

If the machine logs in by itself today, for example for remote access, write that down. Step 6 changes it.

## 2. Snapshot

```bash
sudo pacman -Syu timeshift
sudo systemctl enable --now cronie.service
```

- [ ] Open Timeshift and choose the settings from "Snapshots" in `README.md`. Use BTRFS if `findmnt -no FSROOT /` prints `/@`, otherwise RSYNC
- [ ] RSYNC only: exclude other big folders that are easy to replace
- [ ] Create a snapshot with the comment "Before migration" and wait until it is done
- [ ] Reboot, and check that everything still works after the update

## 3. Switch the dotfiles

Save local changes on a branch. Keep it on this machine; the repo is public.

```bash
cd ~/dotfiles
git switch -c old-setup
git add -A
git commit --no-gpg-sign -m "Save local changes"
git switch main
```

If Git says there is nothing to commit, that is fine.

Remove the old links **before** pulling, while their files still exist:

```bash
systemctl --user disable --now waybar.service swaync.service elephant.service
stow -D waybar swaync walker elephant bibata
find ~/.local/share/icons/Bibata-Modern-Ice -type d -empty -delete
git fetch
git log --oneline origin/main..old-setup    # lists everything only this machine has
git reset --hard origin/main
```

`git reset --hard` makes `main` the same as on GitHub, also if this machine had its own commits. They are safe on `old-setup`. Step 4 brings back what you still need.

If `find` says that the folder does not exist, that is fine. The cursor is a package now, and a leftover folder could hide it.

The bar is gone now. That is expected. Install and link the new setup:

```bash
yay -S --needed - < packages.txt
sudo pacman -D --asexplicit playerctl
stow -R --no-folding */
~/.local/bin/theme-apply tokyo-night
systemctl --user daemon-reload
systemctl --user enable --now quickshell.service ssh-agent.socket
```

- [ ] The bar shows up. If not: `qs log | tail`
- [ ] `notify-send test` shows a notification
- [ ] The launcher, power menu, and theme menu open

Then remove the old programs. Read the list before you say yes:

```bash
sudo pacman -Rns $(pacman -Qq | grep -E '^(waybar|swaync|walker|elephant)')
sudo systemctl enable --now paccache.timer
```

Log out and in again, so the new environment is loaded.

- [ ] `uwsm check is-active && echo yes` prints `yes`
- [ ] `ssh-add -l` finds the SSH agent, and a signed commit works
- [ ] The cursor looks right
- [ ] In a new terminal, `Tab` completes commands and `Ctrl + R` searches the history
- [ ] Pictures, PDFs, and videos open in Loupe, Papers, and mpv
- [ ] `SUPER + CTRL + V` shows the clipboard history, and a password copied from 1Password is not in it

## 4. Monitors

All machines share `main`. Monitors are detected automatically, and settings for monitors that are not connected are ignored. `git diff main old-setup -- hypr` shows what this machine used before.

- [ ] `hyprctl monitors` shows the right size, refresh rate, and scale. If not, add the monitor to `hypr/.config/hypr/modules/monitors.lua`. Use `output = "desc:<model>"` if the port name is already in the file, and leave out the serial number
- [ ] Headless monitors have scale 1, or the bar overlaps
- [ ] Every monitor has its `hl.workspace_rule` lines in the same file, with the exact port name. The bar reads its numbers from them, and shows 1 to 5 for a monitor without any
- [ ] Workspaces 1 to 5 belong to `HDMI-A-1` in the repo. If the first monitor here has another name, change it in those lines; a machine with one monitor does not need them
- [ ] The lock screen shows on all monitors and can be unlocked
- [ ] After pushing, `git pull` on another machine changes nothing there

### Laptop only

- [ ] The bar shows the battery. If that is not built yet, check it with `cat /sys/class/power_supply/BAT*/capacity`
- [ ] `sudo systemctl enable --now power-profiles-daemon.service`, and `powerprofilesctl` lists the profiles
- [ ] The brightness keys work, and the screen dims and comes back when idle
- [ ] Closing the lid locks the screen, and it wakes up again
- [ ] Wi-Fi works, and an external monitor works when plugged in and out

## 5. Spare kernel

- [ ] Create a snapshot, then follow "Spare kernel" in `README.md`
- [ ] Start the spare kernel once and check that Hyprland works
- [ ] Restart and check with `uname -r` that the normal kernel is the default

## 6. Login screen

Last, because it can lock you out. `Ctrl + Alt + F2` must work. Skip this step if the machine has to log in by itself: with greetd, somebody must log in at the machine after every restart before remote access to the desktop works.

```bash
sudo systemctl disable sddm.service    # or the display manager from step 1
sudo install -Dm644 greetd.toml /etc/greetd/config.toml
sudo systemctl enable greetd.service
reboot
```

- [ ] Login works, and `uwsm check is-active && echo yes` prints `yes`
- [ ] Remove the old display manager: `sudo pacman -Rns sddm`
- [ ] Delete `~/.zprofile` if it only starts Hyprland

If it fails, press `Ctrl + Alt + F2`, log in, and run `sudo systemctl disable greetd`. Then enable the old display manager again and reboot.

## 7. Last check

- [ ] Clicking updates in the bar takes a snapshot first
- [ ] Every monitor has a bar with the right workspaces, also in a remote session
- [ ] Sound, network, and the lock screen work
- [ ] `systemctl --failed` and `systemctl --user --failed` are empty
- [ ] `git status` is clean, or only shows this machine's settings
- [ ] Ask IT before changing the firewall on a machine you do not own

If something is badly wrong, `sudo timeshift --restore` goes back to "Before migration". It does not touch `$HOME`, so also run `git switch old-setup` and stow the old packages again.
