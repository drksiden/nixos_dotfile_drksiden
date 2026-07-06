{ config, pkgs, inputs, ... }:
{
  imports = [
    inputs.noctalia.homeModules.default
    inputs.zen-browser.homeModules.default
    ./modules/home/shell.nix
    ./modules/home/starship.nix
    ./modules/home/vim.nix
    ./modules/home/nvim.nix
    ./modules/home/mango.nix
    ./modules/home/noctalia.nix
    ./modules/home/browsers.nix
    ./modules/home/git.nix
    ./modules/home/dev.nix
  ];

  home.username = "drksiden";
  home.homeDirectory = "/home/drksiden";
  home.stateVersion = "26.05";
}
