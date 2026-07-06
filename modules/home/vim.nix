{ ... }:
{
  programs.vim = {
    enable = true;
    settings = {
      expandtab = true;
      shiftwidth = 4;
      number = true;
      relativenumber = true;
    };
    extraConfig = ''
      syntax on
    '';
  };
}
