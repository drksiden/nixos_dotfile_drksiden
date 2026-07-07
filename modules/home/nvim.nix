{ config, pkgs, ... }:
{
  home.file.".config/nvim".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/nixos-dotfiles/config/nvim";

  home.packages = with pkgs; [
    zls
    rust-analyzer
    
    nil
    nixfmt-rfc-style
    lua-language-server
    pyright
    typescript-language-server
  ];
}
