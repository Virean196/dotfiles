# Arch + niri dotfiles

Black-and-white, terminal-style desktop inspired by the `ly` login screen. Built on an ASUS TUF A15 laptop (AMD + NVIDIA) with a second monitor.

## 1. What is installed, and why

The full list of explicitly installed packages is in `packages.txt`.

| Area | Packages | Why |
|---|---|---|
| Login | `ly` | Text login screen on tty1 (unchanged, defaults) |
| Compositor | `niri`, `xwayland-satellite`, `xorg-xwayland` | Scrolling window manager. The last two run X11 apps such as Steam |
| Bar, launcher | `waybar`, `fuzzel` | Status bar and app menu |
| Wallpaper, lock, idle | `swaybg`, `swaylock`, `swayidle` | niri does not do these itself |
| Notifications | `swaync` | Notification daemon and panel |
| Terminal, prompt | `kitty`, `alacritty`, `starship` | `kitty` is the one bound to `Mod+T` |
| Audio | `pipewire-pulse`, `wireplumber`, `pavucontrol` | Sound server and volume window |
| Clipboard | `wl-clipboard`, `cliphist` | Copy/paste and clipboard history |
| Passwords, portals | `mate-polkit`, `gnome-keyring`, `xdg-desktop-portal-gnome` | Admin prompts, secret storage, screen sharing and file pickers |
| Network, Bluetooth | `networkmanager`, `network-manager-applet`, `bluez`, `bluez-utils`, `blueman` | |
| Graphics | `nvidia-open`, `libva-nvidia-driver`, `vulkan-radeon`, `lib32-vulkan-radeon` | NVIDIA driver and AMD Vulkan |
| Laptop | `asusctl`, `rog-control-center`, `power-profiles-daemon`, `brightnessctl` | No ASUS settings were edited. All from the official repositories |
| Snapshots | `timeshift`, `grub-btrfs`, `inotify-tools`, `cronie` | Roll back a broken system |


### Screenshots ###

![Terminal_Nvim](screenshots/Terminal_Nvim.png)
![Fuzzel_Waybar](screenshots/Fuzzel_Waybar.png)

## 2. Configuration

### niri (`config/niri/`)
`config.kdl` only includes the other files.

| File | Contents |
|---|---|
| `input.kdl` | Portuguese layout, numlock on, touchpad off |
| `outputs.kdl` | Laptop 1920x1080@144, HDMI 1920x1080@165 |
| `layout.kdl` | Named workspaces (Main, Browser, Comms, Others), gaps, borders off |
| `startup.kdl` | Polkit agent, clipboard watcher, screenshot path |
| `rules.kdl` | Window rules |
| `binds.kdl` | Keybinds |

Named workspaces are used so they don't disappear or renumber when empty.

Main keys: `Mod+T` terminal, `Mod+D` launcher, `Mod+B` Firefox, `Mod+E` files, `Mod+Ctrl+V` clipboard history, `Mod+Q` close, `Mod+1..4` workspaces, `Mod+Shift+/` full list.

### Look
Colours: background `#000000`, text `#c0c0c0`, focused `#ffffff`, inactive `#555555`. Font: JetBrainsMono Nerd Font. Waybar, fuzzel and Starship follow this.

- Waybar uses the `niri/*` modules (the `sway/*` ones do not work on niri).
- fuzzel has `dpi-aware=no` so it follows each screen's scale.

### Wallpaper
**The image is not in this repo** (its copyright status is unknown). Put your own at:

    ~/Pictures/Backgrounds/bg.jpg

It is loaded by `config/systemd/user/swaybg.service`.

### Neovim (`config/nvim/`)
Written from scratch, using the built-in plugin manager `vim.pack`.

- `lua/config/`: options, colours and keymaps.
- `lua/plugins/`: one file per plugin, each loaded by a `require` in `init.lua`.
- Plugins: treesitter (highlighting), lspconfig (code intelligence), conform (format on save), snacks (file explorer and search), which-key (key hints), bufferline (open files).
- `<` and `>` act as `[` and `]` because of the PT keyboard. The cost: they no longer indent.
- Keys: `Space e` explorer, `Space ff` files, `Space fg` text, `Space w` save, `Space bd` close buffer, `Shift+Left/Right` switch buffer.

Extra tools it needs: `go gopls pyright lua-language-server ruff stylua tree-sitter-cli fd ripgrep base-devel`, plus:

    go install github.com/sqls-server/sqls@latest
    go install golang.org/x/tools/cmd/goimports@latest

### Lock and idle
`swayidle` (`config/systemd/user/swayidle.service`) locks the screen after 10 minutes (600 s), turns the monitors off a second later (601 s), and locks before sleep. `swaylock` is styled black, white and grey in `config/swaylock/config`.

### zram
Compressed swap in RAM, using `zstd`. Stored in `etc/zram-generator.conf`, a copy of `/etc/systemd/zram-generator.conf`.

### Snapshots in GRUB
`grub-btrfsd` has a systemd override so it runs with `--timeshift-auto` and adds Timeshift snapshots to the GRUB menu. A copy is in `etc/grub-btrfsd.service.d/`.

### Timeshift
Automatic daily snapshots, keeping at most 5. Set this up in the Timeshift window; it is not stored in this repo. Snapshots are not a backup: they live on the same disk.

## 3. Repo layout

    dotfiles/
    ├── README.md
    ├── packages.txt
    ├── bashrc
    ├── etc/            (zram-generator.conf, grub-btrfsd override)
    └── config/
        ├── niri/ waybar/ fuzzel/ nvim/ kitty/ swaylock/
        ├── starship.toml
        └── systemd/user/   (swaybg.service, swayidle.service)

The real files live in the repo, and `~/.config` holds **symlinks** (shortcuts) to them. Editing a config therefore edits the repo.

## 4. Creating the repo (one time)

The old setup is kept on a branch called `Hyprland`, and `main` becomes this one.

### Sign in to GitHub

    sudo pacman -S --needed github-cli
    gh auth login
    git config --global user.name "YOUR NAME"
    git config --global user.email "YOUR EMAIL"

`gh auth login` signs you in through the browser (GitHub does not accept your password from git). `--global` applies the name and email to all repos.

### Keep the old setup

    git clone https://github.com/virean196/dotfiles.git ~/dotfiles
    cd ~/dotfiles
    git branch --show-current
    git branch -m Hyprland
    git push -u origin Hyprland

- `clone` downloads the repo.
- `--show-current` prints the branch you are on. **Note it down** (`main` or `master`).
- `branch -m` renames it locally.
- `push -u` uploads it and remembers where it goes.

Check on GitHub that the `Hyprland` branch is there **before continuing**.

### Start a clean main

    git switch --orphan main

`--orphan` starts a branch with no history and no files.

### Move the configs in

    mkdir -p config/systemd/user
    for d in niri waybar fuzzel nvim kitty swaylock; do
        mv ~/.config/$d config/
        ln -s ~/dotfiles/config/$d ~/.config/$d
    done

    for f in starship.toml systemd/user/swaybg.service systemd/user/swayidle.service; do
        mv ~/.config/$f config/$f
        ln -s ~/dotfiles/config/$f ~/.config/$f
    done

    mv ~/.bashrc bashrc
    ln -s ~/dotfiles/bashrc ~/.bashrc

    rm config/waybar/nohup.out
    pacman -Qqe > packages.txt
    mkdir etc
    cp /etc/systemd/zram-generator.conf etc/
    cp -r /etc/systemd/system/grub-btrfsd.service.d etc/

- `mkdir -p` creates the whole folder path.
- The `for` loop repeats the lines for each name.
- `mv` moves the real file into the repo, and `ln -s` leaves a symlink in its old place.
- `rm` deletes a leftover log file.
- `>` writes the package list into a file.

Put this README in `~/dotfiles/` too.

### Commit and upload

    git add .
    git status
    git commit -m "niri setup"

`add .` stages everything here, `status` lets you **check the list for anything private**, and `commit -m` saves it with a message.

If the old branch was `master`:

    git push -u origin main

If the old branch was `main`:

    git fetch
    git push --force-with-lease -u origin main

This **replaces** the old `main` on GitHub, which is why `Hyprland` must be there first. `--force-with-lease` refuses if the remote changed since your last fetch.

Finally, on GitHub: **Settings → General → Default branch → `main`**.

### Day to day

    cd ~/dotfiles
    git add .
    git commit -m "what changed"
    git push

## 5. Restoring on a new machine

1. Install Arch, using btrfs if you want the same snapshot setup.
2. Enable the `multilib` repository in `/etc/pacman.conf` (needed for Steam and `lib32-*`), then run `sudo pacman -Syu`.
3. Get the repo and install the packages:

       sudo pacman -S --needed git
       git clone https://github.com/virean196/dotfiles.git ~/dotfiles
       cd ~/dotfiles
       sudo pacman -S --needed - < packages.txt

   The `-` tells pacman to read names from the file fed in by `<`. If a name is "not found", it comes from the AUR or an extra repository: remove it from the list and install it separately.

4. Link the configs. Existing files are renamed to `.bak` first:

       mkdir -p ~/.config/systemd/user
       for f in niri waybar fuzzel nvim kitty swaylock starship.toml systemd/user/swaybg.service systemd/user/swayidle.service; do
           [ -e ~/.config/$f ] && mv ~/.config/$f ~/.config/$f.bak
           ln -s ~/dotfiles/config/$f ~/.config/$f
       done
       [ -e ~/.bashrc ] && mv ~/.bashrc ~/.bashrc.bak
       ln -s ~/dotfiles/bashrc ~/.bashrc

   `[ -e file ] &&` means "only if it already exists".

5. Copy the system file back and enable services:

       sudo cp ~/dotfiles/etc/zram-generator.conf /etc/systemd/
       sudo cp -r ~/dotfiles/etc/grub-btrfsd.service.d /etc/systemd/system/
       sudo systemctl daemon-reload

       sudo systemctl enable NetworkManager bluetooth cronie grub-btrfsd ly@tty1
       systemctl --user daemon-reload
       systemctl --user enable pipewire-pulse.socket wireplumber.service
       systemctl --user add-wants niri.service waybar.service
       systemctl --user add-wants niri.service swaybg.service
       systemctl --user add-wants niri.service swayidle.service

   `enable` starts a service at boot or login. `--user` means your own services. `daemon-reload` rereads the service files, and `add-wants` starts a service together with niri.

6. Add your wallpaper, install the two Go tools, reboot, then set up Timeshift.
