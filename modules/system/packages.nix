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
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];
}
