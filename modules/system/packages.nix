{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    vim
    wget
    alacritty
    git
    fastfetch
    neovim
    ripgrep
    nil
    nixpkgs-fmt
    nodejs
    gcc
    gnumake
    fd
    unzip
    lazygit
    bottom
    htop
    ghostty
    wmenu
    wl-clipboard
    grim
    slurp
    swaybg
    gvfs
    spotify
    libinput
    nautilus
    sushi
    gnome-tweaks
    codex
    dust
    yazi
    bat
    eza
    zoxide
    delta
    tldr
    lazygit
    image-roll
    mangowc
    wakatime-cli

    # dev
    zig
    rustc
    cargo # Менеджер пакетов для Rust
    go
    python3 # По умолчанию ставит стабильную версию Python 3
    dart
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];
}
