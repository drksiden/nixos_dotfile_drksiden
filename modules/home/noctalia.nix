{ pkgs, ... }:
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

    shell.screenshot = {
        save_to_file = true;
        directory = "~/Pictures/Screenshots";
        filename_pattern = "screenshot_%Y%m%d_%H%M%S";
        copy_to_clipboard = true;
        freeze_screen = true;
        confirm_region = false;
        pipe_to_command = true;
        pipe_command = "pw-play ${pkgs.sound-theme-freedesktop}/share/sounds/freedesktop/stereo/camera-shutter.oga &";
      };
    };
  };
}
