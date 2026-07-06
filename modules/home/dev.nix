{ pkgs, ... }:
{
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;   # кэширует окружения, повторный вход в папку — мгновенный
    enableFishIntegration = true;
  };

  # LSP-серверы и линтеры — держим глобально, они лёгкие и не версионно-чувствительные
  home.packages = with pkgs; [
    gopls
    rust-analyzer
    nodePackages.typescript-language-server
    nodePackages.prettier
  ];
}
