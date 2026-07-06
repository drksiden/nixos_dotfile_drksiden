# nixos-dotfiles

[Русская версия](README.ru.md)

Personal NixOS flake for a Wayland desktop built around
[mangowc](https://github.com/DreamMaoMao/mangowc), Noctalia Shell, Home Manager,
Fish, Starship, Zen Browser and LazyVim.

![NixOS](https://img.shields.io/badge/NixOS-26.05-5277C3?style=for-the-badge&logo=nixos&logoColor=white)
![Flakes](https://img.shields.io/badge/Nix-Flakes-7EBAE4?style=for-the-badge&logo=nixos&logoColor=white)
![Home Manager](https://img.shields.io/badge/Home_Manager-26.05-4B8BBE?style=for-the-badge)
![Wayland](https://img.shields.io/badge/Wayland-mangowc-111111?style=for-the-badge)

## What's Inside

This repository keeps the full system configuration in one place:

- NixOS system modules: `hosts/nixos` and `modules/system`;
- Home Manager user configuration: `home.nix` and `modules/home`;
- Neovim/LazyVim config: `config/nvim`;
- pinned input versions: `flake.lock`.

Current system parameters:

| Parameter | Value |
| --- | --- |
| Flake output | `nixosConfigurations.nixos` |
| Architecture | `x86_64-linux` |
| User | `drksiden` |
| Home directory | `/home/drksiden` |
| Timezone | `Asia/Almaty` |
| NixOS version | `26.05` |

## Desktop

The config builds a minimal, fast and keyboard-oriented desktop:

- `mangowc` as the Wayland compositor/window manager;
- `ly` as the display manager;
- Noctalia Shell for the launcher, control center, settings, volume, brightness
  and screenshots;
- Zen Browser as the default browser;
- Ghostty and Alacritty as terminal options;
- Nautilus, GVFS and Sushi for file management;
- Fish shell, `fzf`, Starship prompt and a small alias set.

## Keybindings

Main Mango bindings from the current config:

| Shortcut | Action |
| --- | --- |
| `Super + Enter` | Open Ghostty |
| `Super + B` | Open Zen Browser |
| `Super + E` | Open Nautilus |
| `Super + Space` | Open Noctalia launcher |
| `Super + C` | Open Noctalia control center |
| `Super + ,` | Open Noctalia settings |
| `Print` | Region screenshot |
| `Super + Print` | Fullscreen screenshot |
| `Super + 1..9` | Switch tag |
| `Super + Shift + 1..9` | Move window to tag |
| `Alt + Tab` | Overview |
| `Super + Q` | Close window |
| `Super + R` | Reload Mango config |

Screenshots are saved to `~/Pictures/Screenshots`, copied to the clipboard and
play the camera shutter sound through `pw-play`.

## Layout

```text
.
|-- flake.nix
|-- flake.lock
|-- home.nix
|-- hosts/
|   `-- nixos/
|       |-- configuration.nix
|       `-- hardware-configuration.nix
|-- modules/
|   |-- system/
|   |   |-- desktop.nix
|   |   |-- hardware.nix
|   |   |-- networking.nix
|   |   |-- nix.nix
|   |   |-- packages.nix
|   |   `-- users.nix
|   `-- home/
|       |-- browsers.nix
|       |-- dev.nix
|       |-- git.nix
|       |-- mango.nix
|       |-- noctalia.nix
|       |-- nvim.nix
|       |-- shell.nix
|       |-- starship.nix
|       `-- vim.nix
`-- config/
    `-- nvim/
```

## Install On A New Machine

These steps assume a fresh NixOS install or an existing NixOS system with
internet access.

### 1. Check flakes

```bash
sudo nix --extra-experimental-features "nix-command flakes" --version
```

If the command works, the commands below can use flakes.

### 2. Clone the repository

The current Neovim config is linked through a symlink to
`/home/drksiden/nixos-dotfiles/config/nvim`, so the simplest setup is:

```bash
cd /home/drksiden
git clone <your-github-repo-url> nixos-dotfiles
cd nixos-dotfiles
```

If the repository lives somewhere else, update `modules/home/nvim.nix` before
building.

### 3. Generate hardware config

On the new machine, replace `hosts/nixos/hardware-configuration.nix` with a file
generated for that exact hardware:

```bash
sudo nixos-generate-config --show-hardware-config > hosts/nixos/hardware-configuration.nix
```

Before applying the system, review disks, filesystems, GPU options and boot
loader settings.

### 4. Adjust machine-specific values

Before the first `switch`, check:

| File | What to change |
| --- | --- |
| `flake.nix` | flake output name, architecture, Home Manager user |
| `hosts/nixos/configuration.nix` | `networking.hostName`, timezone, boot loader |
| `modules/system/users.nix` | username, shell, groups, user packages |
| `home.nix` | `home.username`, `home.homeDirectory`, imports |
| `modules/home/git.nix` | Git name and email |
| `modules/home/nvim.nix` | repository path if it changed |

If you install it for the same `drksiden` user and the same path, the defaults
can stay as they are.

### 5. Build first

```bash
sudo nixos-rebuild build --flake .#nixos
```

If the build succeeds, apply the configuration:

```bash
sudo nixos-rebuild switch --flake .#nixos
```

After the first successful switch, reboot:

```bash
sudo reboot
```

## Daily Commands

```bash
# Apply the system config and Home Manager
sudo nixos-rebuild switch --flake .#nixos

# Test a generation without making it the default
sudo nixos-rebuild test --flake .#nixos

# Build only
sudo nixos-rebuild build --flake .#nixos

# Update flake inputs
nix flake update

# Inspect flake outputs
nix flake show
```

## Packages

System packages:

- editors and CLI: `vim`, `neovim`, `ripgrep`, `fd`, `lazygit`, `bottom`,
  `htop`;
- development: `git`, `nodejs`, `gcc`, `gnumake`, `nil`, `nixpkgs-fmt`;
- Wayland/desktop: `ghostty`, `alacritty`, `wmenu`, `wl-clipboard`, `grim`,
  `slurp`, `swaybg`;
- apps: `spotify`, `discord`, `telegram-desktop`, `vscode`;
- files: `nautilus`, `gvfs`, `sushi`;
- fonts: JetBrainsMono Nerd Font.

Home Manager enables:

- `direnv` and `nix-direnv`;
- LSP/tools: `gopls`, `rust-analyzer`, `typescript-language-server`, `prettier`;
- Fish integrations for `fzf`, Starship and direnv.

## Neovim

`modules/home/nvim.nix` links this repository's `config/nvim` to
`~/.config/nvim`. This keeps the editor config inside the repository and makes
it easy to version with Git.

The config is based on LazyVim. Local settings and plugins live in:

```text
config/nvim/lua/
```

## Important Notes

- `nixpkgs.config.allowUnfree = true` is enabled in `modules/system/nix.nix`.
- Noctalia Cachix is configured in `modules/system/nix.nix`.
- SSH is enabled on port `22`; password authentication is enabled, root login is
  disabled.
- Mango keyboard layouts: `us,ru`, switching through `Ctrl + Alt`.
- `system.stateVersion` and `home.stateVersion` are set to `26.05`; do not
  change them without a reason after installation.
