{ ... }:
{
  programs.noctalia = {
    enable = true;
    systemd.enable = false;
    settings = {
      theme = {
        mode = "dark";
        source = "builtin";
        builtin = "Catppuccin";
      };
    };
  };
}
