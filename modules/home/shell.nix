{ ... }:
{
  programs.fish = {
    enable = true;
    shellAliases = {
      btw = "echo i use nixos, btw";
      ff = "fastfetch";
    };
    interactiveShellInit = ''
      set fish_greeting
    '';
  };

  programs.fzf = {
    enable = true;
    enableFishIntegration = true;
  };
}
