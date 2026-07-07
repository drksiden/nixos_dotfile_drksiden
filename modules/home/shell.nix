{ pkgs, ... }:
{
  # === Shell ===
  programs.fish = {
    enable = true;
    shellAliases = {
      btw = "echo i use nixos, btw";
      ff = "fastfetch";
      # Новые удобные алиасы
      ls = "eza --icons --git";
      ll = "eza -l --icons --git";
      la = "eza -la --icons --git";
      cat = "bat";
      du = "dust";
      cd = "z";           # zoxide
    };

    interactiveShellInit = ''
      set fish_greeting
    '';
  };

  # === CLI Tools с интеграцией ===
  programs = {
    fzf = {
      enable = true;
      enableFishIntegration = true;
    };

    zoxide = {
      enable = true;
      enableFishIntegration = true;
    };

    eza = {
      enable = true;
      enableFishIntegration = true;
    };

    bat = {
      enable = true;
    };

    yazi = {
      enable = true;
      # enableFishIntegration = true;  # если есть
    };
  };

  # === Пакеты без специальных модулей ===
  home.packages = with pkgs; [
    dust
    ripgrep
    fd
    btop
    lazygit
    jq
    delta
    tldr
    # gitui
  ];
}
