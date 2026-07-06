{ lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    papirus-icon-theme
    bibata-cursors
    adwaita-icon-theme
    glib
    dconf
  ];

  environment.pathsToLink = [
    "/share/icons"
  ];

  environment.sessionVariables = {
    XCURSOR_THEME = "Bibata-Modern-Classic";
    XCURSOR_SIZE = "24";
  };

  environment.etc = {
    "gtk-3.0/settings.ini".text = ''
      [Settings]
      gtk-icon-theme-name=Papirus-Dark
      gtk-cursor-theme-name=Bibata-Modern-Classic
      gtk-cursor-theme-size=24
      gtk-application-prefer-dark-theme=1
    '';

    "gtk-4.0/settings.ini".text = ''
      [Settings]
      gtk-icon-theme-name=Papirus-Dark
      gtk-cursor-theme-name=Bibata-Modern-Classic
      gtk-cursor-theme-size=24
      gtk-application-prefer-dark-theme=1
    '';
  };

  programs.dconf = with lib.gvariant; {
    enable = true;
    profiles.user.databases = [
      {
        settings = {
          "org/gnome/desktop/interface" = {
            icon-theme = "Papirus-Dark";
            cursor-theme = "Bibata-Modern-Classic";
            cursor-size = mkInt32 24;
            color-scheme = "prefer-dark";
          };
        };
      }
    ];
  };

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
