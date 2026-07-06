{ ... }:
{
  services.displayManager.ly.enable = true;

  services.xserver = {
    enable = true;
    autoRepeatDelay = 200;
    autoRepeatInterval = 35;
    # windowManager.qtile.enable убран — конфиг qtile удалён, используем Mango
  };

  programs.mango.enable = true;
  programs.firefox.enable = true;
}
